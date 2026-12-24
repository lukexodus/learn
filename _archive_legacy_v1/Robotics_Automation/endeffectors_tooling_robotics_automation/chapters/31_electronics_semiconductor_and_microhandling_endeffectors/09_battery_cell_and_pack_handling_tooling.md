## Battery Cell and Pack Handling Tooling


### Overview and Scope

**Battery cell and pack handling tooling** covers the grippers, fixtures, trays, nests, lifters, and associated sensing used to pick, orient, transport, compress, join, and release lithium-ion cells (cylindrical, prismatic, pouch), their electrode and separator precursors, and the modules and packs built from them. The tooling must hold a part that is **electrically live, chemically reactive, mechanically fragile in specific regions, and sometimes very heavy**.

Typical process stages where this tooling is used:

- **Electrode and separator handling:** sheet picking, stacking, Z-folding, winding-core and jelly-roll transfer
- **Cell assembly:** jelly-roll insertion, tab or current-collector welding, can closing, electrolyte filling, sealing
- **Formation, aging, and grading:** loading cells into compression trays and racks, probing, sorting by measured capacity and resistance
- **Module assembly:** cell stacking with adhesive or thermal interface material, compression, busbar welding
- **Pack assembly:** module placement, cooling hardware, high-voltage (HV) wiring, enclosure closure
- **Pack logistics:** end-of-line test, lifting, vehicle or stationary-system "marriage"
- **Disassembly and recycling:** robotic removal of fasteners, housings, modules, and cells

**Key Points**

- A charged cell **cannot be switched off**. Any conductive tool bridging two terminals, or a terminal and a conductive case, can pass kiloamp-level current. Tooling therefore uses **insulating contact surfaces** and a validated **keep-out zone** around terminals, vents, and busbars.
- Every cell format has **regions that may be touched and regions that may not**. Cylindrical cells tolerate side-wall gripping, prismatic cells tolerate wide-face clamping, and pouch cells tolerate only distributed contact on the flat body. Seals, tabs, vents, and terminals are generally off-limits.
- **Contamination is a safety issue, not just a quality issue.** Conductive particles of tens of micrometers can bridge or pierce a separator that is roughly 10-25 µm thick, creating a latent internal short.
- Moisture reacts with common lithium-ion electrolyte (lithium hexafluorophosphate in organic carbonates) and forms hydrofluoric acid, so cell-assembly areas run in **dry rooms**. Tooling materials must not shed moisture or particles.
- **Fail-safe holding** (spring-closed jaws, vacuum reservoirs with check valves, mechanical locks on pack lifters) matters because a dropped cell, module, or pack is a hazard event.
- Pack-level handling is a **heavy-load lifting problem** with center-of-gravity (CoG) offsets and dynamic factors, combined with HV electrical safety.

---

### Cell Formats and Handling Features

Dimensions and masses vary widely by manufacturer. Treat these as representative and consult the cell specification for handling limits.

| Format | Representative size and mass | Casing and electrical notes | Permitted contact | Avoid |
| --- | --- | --- | --- | --- |
| Cylindrical 18650 | 18 × 65 mm, ~45-50 g | Nickel-plated steel can, can usually at negative potential, positive cap with vent and current-interrupt features | Side wall, can bottom | Cap and header area, crimp groove, damaging the insulating sleeve |
| Cylindrical 21700 | 21 × 70 mm, ~65-75 g | Same as above | Side wall, can bottom | Same as above |
| Cylindrical 4680 | 46 × 80 mm, roughly 350 g (varies) | Larger steel can, tabless designs | Side wall, can bottom | Header, vent, sleeve damage |
| Prismatic (aluminum can) | Around 70 × 175 × 205 mm, ~5.4 kg for a 280 Ah-class cell; smaller EV cells ~0.5-2 kg | Case may be at a terminal's potential or insulated by film, depending on design | Wide faces (with swelling tolerance), narrow faces, bottom | Terminals, vent or burst disc, fill port, laser seams, insulating film |
| Long prismatic ("blade") | Up to ~1 m long, thin, several kg | Flexible long span, relies on pack structure for stiffness | Distributed support along the length | Point loads, bending |
| Pouch | Few mm to ~15 mm thick, 0.1-2 kg | Aluminum laminate film, soft, sealed edges, flexible tabs | Flat body with distributed soft contact | Seal edges, tabs, corner folds, point loads |
| Electrode sheet | Coated foil, total thickness on the order of 100-250 µm (varies) | Copper foil (anode) and aluminum foil (cathode) with brittle coating | Uncoated foil edge, low-pressure porous vacuum | Rubbing the coating |
| Separator | ~10-25 µm polymer film | Extremely thin, static-prone | Non-contact or very soft vacuum | Creasing, particle transfer |
| Module | ~10-50 kg | Busbars, sense wires, end plates | Lifting brackets, end plates | Busbars, sense harness, cooling fittings |
| EV pack | ~300-700 kg (heavier for trucks) | Voltage class B (above 60 V DC) per ISO 6469-3 | Designated lifting points, structural flanges | HV connectors, vent valves, sealing faces |

**Stored energy** sets the hazard scale:

$$E = V_{\text{nom}}\, Q$$

A 3.2 V, 280 Ah cell stores about 896 Wh. A 75 kWh pack stores $75 \times 3.6 = 270\ \text{MJ}$.

**Short-circuit current** is limited only by source and external resistance:

$$I_{sc} \approx \frac{V_{oc}}{R_{int} + R_{ext}}$$

For a large prismatic cell with $R_{int} = 0.25\ \text{m}\Omega$ and a negligible external resistance, $I_{sc} \approx 3.2 / 0.00025 = 12.8\ \text{kA}$. This is an illustrative upper bound. Real values depend on state of charge, temperature, and the contact resistance of whatever bridges the terminals, but it shows why a dropped metal tool is a serious event.

---

### Hazards That Drive Tooling Design

| Hazard | Mechanism | Tooling response |
| --- | --- | --- |
| Terminal short circuit | Conductive tool, fixture, or debris bridges terminals or case | Insulating pads and jaws, keep-out zones, no exposed conductive tool surfaces near terminals, validated insulation on anodized or coated parts |
| Thermal runaway | Internal short, overcharge, overheating, or mechanical abuse triggers exothermic decomposition; self-heating onset is commonly cited in roughly the 80-130 °C range for nickel-rich chemistries, higher for iron-phosphate [Inference: varies by chemistry and cell design] | Force limits, collision avoidance, gas and thermal sensing, isolation and suppression plans |
| Mechanical abuse | Puncture, crush, drop, or excessive clamping damages internal layers | Compliant pads, force-limited grippers, soft contact, drop-quarantine procedure |
| Electrolyte exposure | Flammable solvents, toxic vapors, HF formation on moisture contact | Sealed or protected mechanisms, chemically resistant materials, gas detection, hazardous-area practice where solvent vapor is present |
| Moisture ingress | Moisture reacts with the electrolyte salt | Dry-room operation, non-hygroscopic tooling materials |
| Particle contamination | Conductive debris causes internal shorts or lithium plating sites | Low-shedding materials, shielded motion axes, particle monitoring |
| Electrostatic charging | Very dry air and film peeling cause tribocharging, which attracts particles and can disturb thin separators | Ionizers, grounded dissipative paths where compatible with insulation needs |
| High voltage on modules and packs | Voltage class B above 60 V DC | Lockout procedures, insulated tools, HV interlocks, controlled connection sequence |

#### Insulation vs. ESD: Resolving the Conflict

Tooling near cell terminals must be **insulating** to avoid shorts, while static control normally favors **dissipative** materials. Practical resolution:

- Use insulating, validated pads only at contact areas that could touch conductive cell surfaces.
- Keep the remainder of the end-effector grounded and dissipative where it is clear of any terminal or live conductor.
- Use **ionization** (air blowers or bars) in the dry room to neutralize charge on films and sheets, because very low humidity raises tribocharging.
- Verify insulation resistance of contact surfaces periodically, since wear on coatings (such as anodizing) can expose conductive metal.

---

### System Architecture

A cell-to-pack line typically includes:

1. **Incoming cell logistics:** trays, totes, or magazines with traceability codes.
2. **Array or single-cell transfer robots** (gantry, SCARA, delta, or articulated) with format-specific grippers.
3. **Inspection:** vision for orientation and damage, dimensional checks, and weighing.
4. **Formation and aging racks** with compression and probing.
5. **Sorting and grading** by measured capacity and internal resistance.
6. **Module stacking cells** with compression fixtures and adhesive dispensing.
7. **Joining stations** (laser or ultrasonic welding) with clamping and alignment fixtures.
8. **Pack assembly cells** with heavy lifters, positioning nests, and torque tools.
9. **End-of-line testing**, logging, and shipping or vehicle-marriage stations.

```mermaid
flowchart TD
    A["Incoming cells (trays / totes) with traceability code"] --> B["Optical and dimensional inspection"]
    B --> C{"Within spec and no damage?"}
    C -- "No" --> D["Quarantine bin (damaged-cell protocol)"]
    C -- "Yes" --> E["Array gripper transfer to formation / aging trays"]
    E --> F["Formation, aging, OCV and internal-resistance measurement"]
    F --> G["Grading and sorting into bins"]
    G --> H["Cell stacking into module fixture with compression"]
    H --> I["Adhesive / thermal interface application"]
    I --> J["Busbar placement and welding (laser or ultrasonic)"]
    J --> K["Module end-of-line test (voltage, isolation, weld quality)"]
    K --> L["Pack assembly: module placement, cooling, HV wiring, lid"]
    L --> M["Pack end-of-line: leak, isolation, functional test"]
    M --> N["Pack lift to shipping or vehicle marriage station"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Prismatic Cell Clamp Gripper with Insulated Pads (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold">Prismatic Cell Clamp Gripper with Insulated Pads (svg_diagram)</text>
<text x="380" y="36" text-anchor="middle" font-size="11" fill="#555">Front view, not to scale</text>
<rect x="300" y="44" width="160" height="22" fill="#d9d9d9" stroke="#333" />
<text x="380" y="59" text-anchor="middle" font-size="11">Robot flange</text>
<rect x="320" y="66" width="120" height="22" fill="#f6e7c8" stroke="#333" />
<text x="380" y="81" text-anchor="middle" font-size="11">6-axis F/T sensor</text>
<rect x="270" y="88" width="220" height="28" fill="#dfe8f5" stroke="#333" />
<text x="380" y="106" text-anchor="middle" font-size="11">Parallel gripper (spring-closed)</text>
<rect x="270" y="116" width="16" height="159" fill="#bfbfbf" stroke="#333" />
<rect x="474" y="116" width="16" height="159" fill="#bfbfbf" stroke="#333" />
<rect x="286" y="205" width="14" height="70" fill="#4a9a8a" stroke="#333" />
<rect x="460" y="205" width="14" height="70" fill="#4a9a8a" stroke="#333" />
<rect x="300" y="170" width="160" height="120" fill="#fff8e1" stroke="#333" stroke-width="1.5" />
<rect x="322" y="158" width="26" height="12" fill="#e8b4b4" stroke="#333" />
<rect x="412" y="158" width="26" height="12" fill="#b4c8e8" stroke="#333" />
<text x="335" y="168" text-anchor="middle" font-size="11">+</text>
<text x="425" y="168" text-anchor="middle" font-size="11">-</text>
<rect x="312" y="150" width="136" height="26" fill="none" stroke="#a00" stroke-width="1.2" stroke-dasharray="5,3" />
<text x="380" y="198" text-anchor="middle" font-size="12">Prismatic cell</text>
<line x1="380" y1="212" x2="380" y2="270" stroke="#a00" stroke-width="1.8" marker-end="url(#ga)" />
<text x="392" y="246" font-size="11" fill="#a00">W = m(g + a)</text>
<line x1="226" y1="240" x2="268" y2="240" stroke="#333" stroke-width="1.8" marker-end="url(#ga)" />
<text x="222" y="244" text-anchor="end" font-size="11">F_g</text>
<line x1="534" y1="240" x2="492" y2="240" stroke="#333" stroke-width="1.8" marker-end="url(#ga)" />
<text x="538" y="244" font-size="11">F_g</text>

<text x="278" y="302" text-anchor="middle" font-size="11">Insulating pad</text>

<text x="482" y="302" text-anchor="middle" font-size="11">Insulating pad</text>

<text x="380" y="322" text-anchor="middle" font-size="11" fill="#555">Dashed red box: keep-out zone (terminals, vent, busbar area). Pads touch only the wide faces.</text>

<text x="380" y="338" text-anchor="middle" font-size="11" fill="#555">Spring-closed jaws hold the cell on power loss. Pad compliance absorbs swelling and thickness tolerance.</text>

</svg>

---

### End-Effectors by Cell Format

#### Cylindrical Cells

Cylindrical cells are small, numerous, and regular, so tooling is built around **array handling**.

- **Mechanical finger grippers (side-wall clamping):** spring-loaded or pneumatic fingers with insulating, compliant pads grip the can's cylindrical surface. Gripping at the side wall keeps contact away from the header.
- **Internal-diameter and cavity grippers:** nests with sprung cups or sleeves hold cells in a tray-matched pitch. Tray-to-gripper pitch must match, and variable-pitch (servo or cam-driven) grippers convert between a tight tray pitch and a wider process pitch.
- **Vacuum cup arrays:** each cup contacts the flat can bottom or cap face. This is common for loading rows into trays, but contact on the cap must be avoided unless validated, because it carries vent and interrupt hardware.
- **Magnetic pick-up:** steel cans respond to magnets, and electro-permanent magnets offer fail-safe holding. Aluminum prismatic and pouch cells are non-magnetic, and magnetic tooling attracts ferrous particles, so surfaces need disciplined cleaning. Verify the field strength and any effect on nearby sensors against the cell supplier's guidance.
- **Tube or sleeve grippers:** a tube slightly larger than the cell guides it in under vacuum or gravity, which gives lateral positioning and avoids pad wear.

**Throughput relation** for an array gripper picking $n$ cells per cycle in cycle time $t_{cycle}$ seconds:

$$\text{cells/min} = \frac{60\,n}{t_{cycle}}$$

For example, $n = 16$ and $t_{cycle} = 4\ \text{s}$ gives 240 cells/min.

**Jelly-roll handling:** the wound electrode assembly is delicate. Expanding-mandrel (inner-diameter) grippers lift it by the core, and side contact is kept soft and light to avoid shifting windings.

#### Prismatic Cells

Prismatic cells are heavy and have wide, flat faces, so **clamping on the wide faces** or **supporting from the bottom** is common.

- **Parallel clamp grippers:** two compliant pads press the wide faces. Cell thickness varies with tolerance and swelling, so use **force-controlled or spring-closed** jaws rather than position-controlled ones.
- **Fork and underside support:** thin fork tines slide beneath the cell, with side stops preventing slip. This is common for large cells where face clamping would load the casing.
- **Vacuum on the wide face:** feasible on large flat faces, though sealing is sensitive to blue-film wrinkles, adhesive residue, and surface contamination.
- **Terminal and vent protection:** the gripper geometry physically blocks tool contact with the terminal area, for example by a shaped shroud, and its insulating cover is verified.
- **Case potential:** the aluminum can can be at a terminal potential in some designs, so pads and jaws must be insulating even when the face looks "neutral."

**Swelling and compression.** Prismatic cells swell with state of charge and aging, and many specify a compression pre-load or pressure window in modules. Cell makers publish this value, and it can be a fraction of a megapascal up to higher values depending on chemistry and format [Inference: varies widely]. The stacking gripper and the module compression fixture must be designed around the supplier window.

#### Pouch Cells

Pouch cells have a soft laminate case and no rigid structure, so **distributed, gentle contact** is mandatory.

- **Porous-plate or multi-cup vacuum grippers:** a porous ceramic, sintered plastic, or soft multi-cup plate spreads suction across the flat body and avoids localized wrinkling. Vacuum level is kept modest and verified against the cell supplier's limits.
- **Soft-pad flat clamps:** broad pads on the flat body, with edge guides that never press the seals.
- **Frame or cartridge handling:** some designs place pouch cells in rigid frames or cartridges, which then become the gripped part. This removes direct body contact.
- **Tab protection:** tabs are thin and fatigue-sensitive. Tooling never pulls or bends them, and end-of-pick motion avoids snagging.
- **Seal-edge avoidance:** seals are structural and moisture barriers, so the gripper footprint must be clear of them.
- **Degassing and swelling:** formation produces gas that is released by trimming or piercing a gas pocket, followed by re-sealing. Tooling for these steps combines a holding fixture and a controlled-force sealing or cutting head.

#### Electrode and Separator Handling

For stack-type cells, individual electrode sheets and separators are picked and stacked at high rates.

- **Porous-plate vacuum** with soft, low suction picks one sheet at a time from a magazine or conveyor.
- **Non-contact Bernoulli pick-up** can handle sheets without touching the coating, but offers weak lateral control, so it is paired with edge guides.
- **Edge or foil-tab gripping** uses the uncoated foil margin to hold the sheet.
- **Z-fold and single-sheet stacking** need alignment of each layer to a stacking table, commonly with sub-millimeter placement tolerance (often a few tenths of a millimeter, varying by design), because anode overhang over the cathode is a safety and performance requirement.
- **Static control:** thin films cling to the tooling. Ionizers and appropriate materials reduce sticking and particle attraction.
- **Foreign-particle control:** conductive particles on a stack can penetrate the separator, so grippers use low-shedding materials and are cleaned on a schedule.

#### Modules and Packs

- **Module grippers:** lift by end plates or dedicated brackets using hooks, clamps, or fork supports. Sense wiring, busbars, and cooling fittings are protected by keep-out geometry.
- **Pack lifters:** use designated lifting points. Typical architectures are forklift-style supports under the housing, overhead spreaders with hooks or pins at structural flanges, or conveyors and pallets with locating pins.
- **Positioning nests** with floating pins and lead-ins allow the pack to settle onto vehicle or test fixtures with a controlled engagement.
- **Quick-change tool plates** allow the same robot to switch between module sizes.

---

### Contact Materials and Surface Design

| Material | Good for | Notes |
| --- | --- | --- |
| Polyurethane (cast) | Compliant, wear-resistant pads | Select grades free of paint-wetting-impairing substances (PWIS, including silicone) if downstream adhesive, sealing, or painting is sensitive |
| PEEK, PTFE, UHMW-PE | Low-particle, chemically resistant, non-hygroscopic contact and guide surfaces | Harder than elastomers, so they provide lower friction |
| Silicone elastomers | Very high friction | Siloxane transfer can interfere with adhesives and surface treatments, so many battery plants prohibit it |
| Anodized aluminum | Light structural parts | The anodized layer is insulating only while intact, so inspect it for wear and add a verified insulating coating where required |
| Insulating composites (glass-epoxy, FR4, G10) | Jaws, shrouds, spacers near terminals | Check for dust shedding at cut edges |
| Ceramic | Hard, insulating, wear-resistant | Brittle, can chip |
| Nylon (polyamide) | General tooling | Hygroscopic, so it can carry moisture into a dry room and change dimensions. Usually avoided there |
| Bare copper, brass, zinc, steel | Structural only if isolated | Metal particles in these families are contamination risks, so keep them out of contact regions |

Design rules:

- Keep contact **pressure** within the cell supplier's limit. Pad pressure is $p = F_g/A_{pad}$, so larger pad area lowers pressure for the same clamp force.
- Add **crowned or lead-in edges** to pads so edge loading is avoided.
- Select **dry-room-compatible lubricants**, or avoid lubricants entirely, because oils and greases transfer to cells.
- Plan for **pad replacement intervals** since wear changes friction, sheds particles, and can expose conductive substrate.

---

### Gripping Mechanics

#### Friction Clamp

For parallel jaws with friction coefficient $\mu$ at each of two pads, holding a part of mass $m$ against gravity plus a vertical acceleration $a$ with safety factor $SF$:

$$2\,\mu\,F_g \ge SF \cdot m\,(g + a)$$

The required clamp force is therefore:

$$F_g \ge \frac{SF\, m\,(g + a)}{2\mu}$$

Typical practice uses $SF \ge 2$ for production equipment and higher where a drop is hazardous. Friction depends on humidity, contamination, and pad wear, so measure it on the real pad and cell surfaces. The calculation must also respect the maximum permitted face pressure and the supplier's clamping limit.

#### Vacuum Holding

Holding force of a vacuum pad of effective area $A_{eff}$ at differential pressure $\Delta p$:

$$F_v = \Delta p \, A_{eff}$$

For a horizontal pad lifting a part, the minimum area is:

$$A_{eff} \ge \frac{SF\, m\,(g + a)}{\Delta p}$$

For a pad on a vertical face, friction must carry the load, so $\mu F_v \ge SF\, m\,(g + a)$. For pouch cells, force-based area is a lower bound only. The plate is sized for **support and even pressure**, covering much more of the body than force alone requires.

#### Lifting Forks and Center of Gravity

For two parallel forks spaced $s$ apart, with the CoG offset $e$ from the midline toward fork A, and a total design load $W = m\,g\,\psi$ (where $\psi$ is a dynamic factor, commonly 1.2-1.5 for lifting equipment):

$$R_A = \frac{W}{2}\left(1 + \frac{2e}{s}\right), \qquad R_B = \frac{W}{2}\left(1 - \frac{2e}{s}\right)$$

If $e \ge s/2$ the load tips. CoG offsets are real for packs, since modules, coolant, and HV hardware are unevenly distributed, so measure or compute the CoG for each variant.

#### Acceleration and Slip

For a part resting on friction pads, slip begins when $a > \mu g / SF$. Use jerk-limited motion, edge stops with clearance, and slip detection by sensing or vision after moves.

---

### Alignment, Compression, and Joining Fixtures

#### Cell Stacking

Module stacking places cells face to face with adhesive or thermal pads. Key issues:

- **Pitch accuracy** accumulates over the stack, so a stack of $N$ cells can accumulate cell-thickness tolerance. Measure and sort, or use compensating pads.
- **Compression fixtures** apply a controlled force while adhesive cures, and end plates or straps then hold the module at its preload.
- **Adhesive handling:** pad materials must be compatible with the adhesive, and no wiping that smears adhesive onto terminals.

#### Busbar Welding Fixtures

Laser and ultrasonic welding require tight contact between tab or terminal and busbar:

- Clamp fixtures press the joint flat with a controlled gap, often below a tenth of a millimeter for laser welding (varies by process and material).
- Fixtures must be thermally resilient, spatter-resistant, and non-conductive where adjacent to live terminals.
- Fume and spatter extraction protect the cell surface and sense wiring from contamination.

#### Position Error Budget

Independent position errors combine by root-sum-square (RSS), meaning the square root of the sum of squared 1σ contributions:

$$\sigma_{total} = \sqrt{\sum_i \sigma_i^{2}}$$

**Example (illustrative, 1σ):**

| Contributor | Value (mm) |
| --- | --- |
| Robot repeatability | 0.05 |
| Pad slip and release shift | 0.10 |
| Cell dimensional tolerance | 0.15 |
| Fixture location | 0.05 |
| Vision measurement | 0.03 |
| **RSS total** | **~0.196** |

$\sqrt{0.05^2 + 0.10^2 + 0.15^2 + 0.05^2 + 0.03^2} = \sqrt{0.0384} \approx 0.196\ \text{mm}$, so a $3\sigma$ spread is roughly 0.59 mm. If the downstream process (welding gap, connector engagement, or stack overhang) cannot tolerate that, correct the dominant contributor, which here is the cell tolerance, through sorting, measurement, or active compensation.

---

### Formation, Aging, and Grading Tooling

- **Formation trays and racks** hold cells under compression while charge and discharge circuits connect through spring probes or contact plates. Handling must seat each cell squarely within probe reach and without damaging terminals.
- **Pouch formation fixtures** apply plate pressure to control thickness and gas distribution.
- **Array loaders** place many cells into trays per cycle, so a single mispick cascades across a whole tray. Pitch, tilt, and presence checks are essential.
- **Grading and sorting:** after measuring open-circuit voltage (OCV) and internal resistance, cells are placed into bins. Gripper-mounted or station probes must have insulated, spring-loaded contacts.
- **Thermal considerations:** cells can be warm after formation, and tooling materials must tolerate that temperature without softening.
- **Leakage and venting checks:** inspect for electrolyte residue, which can corrode tooling and pose a chemical hazard.

---

### Pack-Level Handling and Lifting

Pack handling combines heavy-load lifting with HV electrical safety.

- **Load path:** lift through the structural flanges, brackets, or designated points specified by the pack design, not through the cover or cooling hardware.
- **Dynamic factor:** use a design factor on mass (see the fork reaction equation) to account for acceleration and shock.
- **CoG verification:** use load cells or tilt sensors to detect off-balance lifts before transfer.
- **Marriage with the vehicle or enclosure:** guide pins with lead-ins, floating nests, and vision-based alignment bring the pack to its mounting bolts and HV connector interfaces. Engagement forces are monitored.
- **HV safety:** below-the-hook devices and nests must be insulated or isolated from HV conductors, and HV interlocks and lockout procedures apply when the pack is energized or connectors are accessible.
- **Fail-safe features:** mechanical locks that hold on power loss, redundant load paths, and independent overload protection.
- **Leak and sealing checks:** lifting and placing must not disturb seals or coolant fittings.

---

### Dry-Room and Cleanroom Practice

- Cell assembly commonly runs at a dew point of about −40 °C to −60 °C or lower, depending on the plant and process step. For reference, the water vapor density at saturation is roughly 120 mg/m³ at −40 °C, about 40 mg/m³ at −50 °C, and about 11 mg/m³ at −60 °C (approximate values over ice).
- Tooling materials must have **low outgassing and low moisture absorption**. Avoid hygroscopic plastics, and bake or pre-condition new parts before entry where required.
- **Motion axes** (belts, bearings, cable carriers) are shielded or placed below the product, with local extraction near particle sources.
- **Operators and robots** must not carry moisture or particles into the room. Airlocks and controlled material transfer apply to tooling changes.
- Dry air raises static risk, so ionization and monitoring are standard.
- Where flammable solvent vapor can be present (for example, electrolyte filling), equipment may need hazardous-area certification under the applicable explosive-atmosphere rules (IEC 60079 series and equivalents). Confirm zone classification with the site safety team.

---

### Sensing, Verification, and Traceability

| Check | Method | Purpose |
| --- | --- | --- |
| Presence and mispick | Vacuum pressure, finger position, optical sensor | Detect missing or dropped cells |
| Weight | Force/torque sensor or load cell | Detect double picks, missing electrolyte, or wrong variant |
| Orientation and polarity | Vision on terminals, laser marking, or code reading | Prevent reversed stacking or wrong cell type |
| Dimensional and swelling check | Laser or confocal thickness measurement | Reject swollen or deformed cells |
| Surface damage and leakage | Vision, lighting tuned for wet residue and dents | Catch case damage and electrolyte leaks |
| Clamp force and displacement | Gripper feedback, load cells | Verify pad contact and compression |
| Insulation integrity of tooling | Periodic insulation resistance test | Detect worn coatings |
| Gas, smoke, temperature | Gas sensors (hydrogen, carbon monoxide, VOC), thermal cameras | Early thermal-event detection |
| Traceability | Cell and module ID reading, logging of handling data | Link events to specific cells for quality and recall analysis |

---

### Safety and Fail-Safe Design

- **Hold on power loss:** use spring-closed or self-locking grippers, vacuum with reservoirs and check valves plus pressure monitoring, and mechanical locks for pack lifters.
- **Force limiting:** limit gripper force and robot collision force so a crash cannot crush a cell.
- **Drop and abuse protocol:** any dropped, crushed, or punctured cell is quarantined and inspected per the cell supplier's guidance. Never reintroduce it to the line.
- **Thermal event response:** detection triggers a defined stop sequence, isolation of the zone, extraction and suppression per the site plan, and notification of personnel. Robots should not move a burning or venting cell unless a validated safe path and chute exist.
- **Electrical safety:** no bare conductive tools or fixtures over exposed terminals, use insulated tools, and follow lockout and verified-isolation procedures for HV work.
- **Safety-rated controls:** safety functions follow the applicable functional safety and robot safety standards, with validated performance levels.

```mermaid
flowchart TD
    A["Sensor alarm: gas, temperature, smoke, or abnormal cell voltage"] --> B["Freeze robot motion and hold gripper in safe state"]
    B --> C{"Cell in gripper?"}
    C -- "Yes" --> D["Move to isolation chute only if a validated safe path exists"]
    C -- "No" --> E["Isolate zone, start extraction and suppression per site plan"]
    D --> E
    E --> F["Notify personnel and follow emergency procedure"]
    F --> G["Quarantine affected cells and log traceability data"]
```

---

### Implementation Examples

#### Clamp Force and Vacuum Area Calculator (Python)

```python
G = 9.81  # m/s^2


def clamp_force(mass_kg, mu, accel, sf=2.0, pads=2):
    """Minimum jaw force (N) so friction holds the part against gravity plus acceleration."""
    return sf * mass_kg * (G + accel) / (pads * mu)


def vacuum_area(mass_kg, accel, delta_p_pa, sf=3.0):
    """Minimum effective vacuum area (m^2) for a horizontal pad lifting a part."""
    return sf * mass_kg * (G + accel) / delta_p_pa


CASES = [
    ("21700 cylindrical cell", 0.07, 0.6, 5.0),
    ("4680 cylindrical cell", 0.36, 0.6, 5.0),
    ("Prismatic cell 5.4 kg", 5.4, 0.6, 3.0),
    ("Module 30 kg", 30.0, 0.5, 2.0),
]

if __name__ == "__main__":
    for name, m, mu, a in CASES:
        f = clamp_force(m, mu, a)
        print(f"{name} | m={m} kg | mu={mu} | a={a} m/s^2 | F_clamp >= {f:.2f} N")
    area = vacuum_area(0.9, 3.0, 30e3)
    print(f"Pouch 0.9 kg | vacuum 30 kPa | A_eff >= {area * 1e4:.1f} cm^2")
```

**Output**

```plaintext
21700 cylindrical cell | m=0.07 kg | mu=0.6 | a=5.0 m/s^2 | F_clamp >= 1.73 N
4680 cylindrical cell | m=0.36 kg | mu=0.6 | a=5.0 m/s^2 | F_clamp >= 8.89 N
Prismatic cell 5.4 kg | m=5.4 kg | mu=0.6 | a=3.0 m/s^2 | F_clamp >= 115.29 N
Module 30 kg | m=30.0 kg | mu=0.5 | a=2.0 m/s^2 | F_clamp >= 708.60 N
Pouch 0.9 kg | vacuum 30 kPa | A_eff >= 11.5 cm^2
```

These are force-based minimums. The prismatic and module values must also be checked against the allowed face pressure (divide $F_g$ by pad area), and the pouch area is a lower bound, because real pouch plates are sized for support and distribution.

#### Pack Lifting Fork Reactions (Python)

```python
G = 9.81


def fork_reactions(mass_kg, fork_spacing_m, cog_offset_m, dyn_factor=1.25):
    """Vertical reactions (N) on two parallel lifting forks.

    cog_offset_m is the center-of-gravity offset from the fork midline,
    positive toward fork A.
    """
    w = mass_kg * G * dyn_factor
    ratio = 2.0 * cog_offset_m / fork_spacing_m
    if abs(ratio) >= 1.0:
        raise ValueError("Center of gravity outside the fork span: load will tip")
    return 0.5 * w * (1.0 + ratio), 0.5 * w * (1.0 - ratio)


if __name__ == "__main__":
    mass, spacing, rating = 450.0, 0.9, 3000.0
    for e in (0.0, 0.06, 0.12):
        ra, rb = fork_reactions(mass, spacing, e)
        status = "OK" if max(ra, rb) <= rating else "OVERLOAD"
        print(f"e={e * 1000:.0f} mm | fork A={ra:.1f} N ({ra / rating:.1%}) | "
              f"fork B={rb:.1f} N ({rb / rating:.1%}) | {status}")
```

**Output**

```plaintext
e=0 mm | fork A=2759.1 N (92.0%) | fork B=2759.1 N (92.0%) | OK
e=60 mm | fork A=3126.9 N (104.2%) | fork B=2391.2 N (79.7%) | OVERLOAD
e=120 mm | fork A=3494.8 N (116.5%) | fork B=2023.3 N (67.4%) | OVERLOAD
```

A balanced 450 kg pack at a 1.25 dynamic factor loads each fork to 92% of a 3000 N rating, but a CoG offset of only 60 mm overloads one fork. This is why CoG verification, adjustable fork spacing, or rating margin is required. The numbers are illustrative.

#### Vacuum Pick with Mass Verification (Python Interface Sketch)

This sketch assumes a robot object that exposes motion, vacuum, and force-sensing methods. The method names are placeholders, and the force/torque sensor is assumed to be zeroed with the empty gripper.

```python
from dataclasses import dataclass


@dataclass
class PickParams:
    contact_force_n: float = 3.0
    vacuum_ok_kpa: float = -25.0      # gauge pressure to reach (more negative = stronger)
    vacuum_hold_kpa: float = -18.0    # weakest acceptable gauge pressure while carrying
    vacuum_timeout_s: float = 0.6
    lift_height_mm: float = 10.0
    lift_speed_mm_s: float = 20.0
    expected_mass_kg: float = 0.90
    mass_tol_frac: float = 0.05
    place_force_limit_n: float = 8.0


def pick_pouch_cell(robot, p: PickParams, g: float = 9.81):
    # 1. Approach until the plate touches the cell with a light force.
    robot.move_z_until_force(speed_mm_s=10.0, fz_limit_n=p.contact_force_n)

    # 2. Apply vacuum and require a seal within the timeout.
    robot.vacuum_on()
    if not robot.wait_vacuum(p.vacuum_ok_kpa, timeout_s=p.vacuum_timeout_s):
        robot.vacuum_off()
        robot.retract()
        return "NO_SEAL"

    # 3. Lift a short distance, let it settle, then verify mass and vacuum.
    robot.lift(p.lift_height_mm, speed_mm_s=p.lift_speed_mm_s)
    robot.wait_settled()
    mass_kg = robot.force_z_n() / g
    if abs(mass_kg - p.expected_mass_kg) > p.mass_tol_frac * p.expected_mass_kg:
        # Keep holding the cell and go to a safe point. Never release over a conveyor.
        return "MASS_FAULT_HOLD"
    if robot.vacuum_kpa() > p.vacuum_hold_kpa:
        return "VACUUM_DROP"
    return "HELD"


def place_cell(robot, p: PickParams):
    # Lower until a small contact force indicates the cell is seated, then release gently.
    robot.move_z_until_force(speed_mm_s=5.0, fz_limit_n=p.place_force_limit_n)
    robot.vacuum_off()
    robot.blow_off_ionized(duration_s=0.15)   # short ionized pulse to neutralize charge
    robot.lift(5.0, speed_mm_s=30.0)
    return "PLACED"
```

In a production cell, add watchdog timers, a vacuum-loss interlock that stops motion, per-recipe parameters for each cell variant, logging of vacuum and force traces against each cell ID, and a defined recovery path for each fault state.

---

### Standards and References

Confirm current revisions and which apply to your product and region.

- **UN 38.3:** transport testing for lithium batteries
- **IEC 62133-2, IEC 62619, IEC 62660 series:** safety and performance of portable, industrial, and EV traction cells
- **UL 1973, UL 2580, UL 9540A:** stationary batteries, EV batteries, and thermal runaway propagation test method
- **ISO 12405 series, ISO 6469 series, UN GTR 20, UNECE R100, GB 38031:** EV traction battery testing, electrical safety, and regional safety requirements
- **NFPA 855:** installation of stationary energy storage systems
- **ISO 10218-1/-2, ISO 13849-1:** industrial robot safety and safety-related control systems
- **Machinery Directive 2006/42/EC and Machinery Regulation (EU) 2023/1230** (the regulation applies from January 2027): machinery safety in the EU
- **EN 13155, ASME B30.20:** lifting attachments and below-the-hook lifting devices
- **ISO 14644-1:** cleanroom classification
- **ANSI/ESD S20.20, IEC 61340-5-1:** electrostatic discharge control programs
- **IEC 60079 series:** equipment in explosive atmospheres

---

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Typical countermeasures |
| --- | --- | --- |
| Terminal short or arc during handling | Conductive tool or worn insulation near terminals | Insulating shrouds, keep-out geometry, periodic insulation tests |
| Cell case dented or crushed | Excess clamp force, missing force limit, collision | Force-limited jaws, soft pads, collision detection |
| Pouch seal damage or tab cracking | Gripper touching seals, tab bending, point loads | Footprint clear of seals, tab guards, distributed contact |
| Vacuum fails to seal | Wrinkled film, contamination, worn cups | Cleaning, porous plate, cup inspection schedule |
| Cell slips in gripper | Low friction, contamination, high acceleration | Pad replacement, jerk-limited trajectories, higher safety factor, edge stops |
| Double pick or missing cell | Sticking cells, static, mispick | Weight check, ionization, separator comb or retract motion |
| Electrode misalignment in stack | Static cling, sheet slip, calibration drift | Ionizers, stacking-table alignment, vision correction |
| Particle contamination found in cells | Pad wear, metal shedding, sliding contact | Material change, shielding, extraction, cleaning schedule |
| Moisture-related defects | Hygroscopic tooling, dry-room breach | Material review, bake-out, dew-point monitoring |
| Adhesive contamination of terminals | Pad transfer, uncontrolled dispense | Keep-out, shrouds, dispense verification |
| Weld defects | Poor clamp contact, gap, misalignment | Fixture inspection, gap measurement, alignment checks |
| Pack lift tilt or overload | CoG offset, wrong variant | CoG verification, adjustable lifting points, load cell check |
| Intermittent faults after maintenance | Calibration drift, tool offsets, worn pads | Recalibrate, verify with a gauge cell, record pad life |

---

### Selection Guide and Design Checklist

| Requirement | Suggested approach |
| --- | --- |
| High-volume cylindrical cell loading | Variable-pitch array gripper with insulating pads, per-cell presence sensing |
| Steel-can cylindrical cells, clean environment | Electro-permanent magnetic or mechanical grippers with strict cleaning |
| Heavy prismatic cells | Force-controlled parallel clamp or underside fork with side stops, insulating shroud over terminals |
| Pouch cells | Porous-plate vacuum or soft broad pad clamp, edge guides clear of seals and tabs |
| Electrode and separator stacking | Soft porous vacuum or non-contact pick with ionization and vision alignment |
| Module handling | Bracket or end-plate grippers with busbar and sense-harness keep-out |
| Pack lifting | Designated lift points, CoG-checked spreader or fork, mechanical locks, load cell monitoring |
| Dry room operation | Non-hygroscopic, low-particle materials, sealed motion axes |

**Design checklist:**

1. Obtain the cell, module, or pack handling specification and identify permitted and prohibited contact regions.
2. Define insulating contact surfaces and keep-out zones, and verify insulation resistance.
3. Calculate clamp or vacuum capacity with a safety factor, and check face pressure against the supplier limit.
4. Select pad and structural materials for cleanliness, moisture, chemical resistance, and PWIS compatibility.
5. Design for fail-safe holding on power or air loss.
6. Build the position error budget and confirm it fits downstream tolerances (stacking, welding, connector engagement).
7. Include sensing for presence, weight, orientation, damage, and traceability.
8. Add thermal event detection and a defined response procedure.
9. Verify lifting equipment against dynamic factors and CoG ranges, and apply the relevant lifting and machinery standards.
10. Plan inspection, pad replacement, recalibration, and requalification intervals.

**Conclusion**

Battery handling tooling is a **hazard-aware contact design problem**. The part is energized, flammable, contamination-sensitive, and in some formats physically delicate, so the gripper's first job is to touch only what may be touched, with insulating, clean, and compliant surfaces. Clamp and vacuum forces are sized from mass, acceleration, and friction with generous safety factors, then checked against the cell's pressure limits. Alignment and compression fixtures control the accumulated tolerance that downstream joining and assembly steps depend on. At pack scale the problem shifts to lifting mechanics, CoG control, and high-voltage safety. Across all scales, fail-safe holding, sensing, traceability, and a defined response to abnormal events turn a good gripper into a safe production system.

**Related Topics**

- Electrode stacking, Z-folding, and winding machine tooling
- Tab and busbar laser and ultrasonic welding fixtures
- Electrolyte filling, degassing, and sealing station design
- Formation and aging rack mechanics and probe contact design
- Dry-room design, dew-point control, and material qualification
- Particle control and cleanliness validation for cell assembly
- Cell-to-pack and cell-to-chassis assembly architectures
- Thermal interface material and structural adhesive dispensing
- High-voltage safety, lockout procedures, and insulation testing
- Thermal runaway detection, propagation testing, and suppression
- Robotic battery disassembly and recycling end-effectors
- Battery swap station mechanisms and vehicle-pack alignment
- Collaborative robot safety for heavy and hazardous payloads
- Quick-change tool systems and variable-pitch gripper design