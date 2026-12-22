## Bill of Materials


### Overview

A **Bill of Materials (BOM)** is the structured, authoritative list of every physical part, material, and consumable needed to build, install, and maintain a control panel. For a PLC-based panel, it covers the enclosure, power distribution and protection devices, the PLC and its I/O, drives, operator devices, terminals, wire, labels, mounting hardware, and cooling equipment. Many BOMs also list non-physical deliverables such as software licenses and documentation.

The BOM links the design, which lives in schematics and layouts, to the real world of purchasing, fabrication, inspection, commissioning, and maintenance. Each line ties a **tag** (for example `K3` or `PS1`) on the drawings to a specific **manufacturer part number** that can be bought and installed.

A good BOM:

- Is **complete**: every device shown on the schematics and layouts appears, including bulk and consumable items.
- Is **unambiguous**: each line identifies exactly one orderable part, not a vague description.
- Is **consistent** with the schematics, panel layout, wire lists, and nameplate schedules.
- Carries the **ratings and approvals** needed for compliance (voltage, current, short-circuit rating, listing marks, enclosure Type).
- Is **revision-controlled** so that purchased, built, and documented configurations stay in agreement.

### Purposes and Users

| User | How They Use the BOM |
| --- | --- |
| **Design engineer** | Verifies that selected parts meet electrical, thermal, and environmental requirements |
| **Estimator / project manager** | Builds the cost estimate, budget, and schedule from quantities, prices, and lead times |
| **Purchasing** | Issues requests for quotation and purchase orders, and consolidates orders by vendor |
| **Receiving / stores** | Checks delivered parts against the ordered list |
| **Panel fabricator** | Pulls parts, cuts DIN rail and duct, and builds the panel to the drawings |
| **Inspector / quality assurance** | Confirms listed or recognized components, ratings, and tagging against the BOM |
| **Commissioning technician** | Locates devices and confirms part numbers when diagnosing problems |
| **Maintenance planner** | Derives the spare-parts list and replacement part numbers for the life of the system |
| **Compliance / certification body** | Reviews component listings and ratings when evaluating the assembly |

### BOM Types and Levels

#### Types by Project Phase

| BOM Type | Purpose | Typical Content |
| --- | --- | --- |
| **Engineering BOM (EBOM)** | Captures design intent as generated from the schematics | Tagged devices, ratings, preferred and alternate parts |
| **Purchasing BOM** | Optimized for ordering | Vendor part numbers, pack sizes, quantities rounded to orderable units, prices, lead times |
| **Manufacturing BOM (MBOM)** | Optimized for building | Parts grouped by sub-assembly or build step, including cut-to-length items |
| **As-built BOM** | Records what was actually installed | Final part numbers after substitutions and field changes, with a revision stamp |
| **Spares BOM** | Defines recommended spare parts | Critical and wear items with recommended quantities |

#### Structure: Flat vs Multi-Level

- A **flat (single-level) BOM** is one list of all parts. It is simple and suits small panels.
- A **multi-level (indented) BOM** nests parts under sub-assemblies, such as a door assembly or a drive sub-panel. It suits large panels or panels built in modules.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-label="Multi-level hierarchy of a control panel bill of materials showing the panel assembly and six major groups with example items">
<rect x="0" y="0" width="760" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">BOM Hierarchy of a Control Panel (svg_diagram)</text>
<rect x="280" y="42" width="200" height="38" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="380" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a4fa0">Panel Assembly CP-101</text>
<line x1="380" y1="80" x2="380" y2="110" stroke="#555555" stroke-width="2" />
<line x1="75" y1="110" x2="685" y2="110" stroke="#555555" stroke-width="2" />
<line x1="75" y1="110" x2="75" y2="140" stroke="#555555" stroke-width="2" />
<line x1="197" y1="110" x2="197" y2="140" stroke="#555555" stroke-width="2" />
<line x1="319" y1="110" x2="319" y2="140" stroke="#555555" stroke-width="2" />
<line x1="441" y1="110" x2="441" y2="140" stroke="#555555" stroke-width="2" />
<line x1="563" y1="110" x2="563" y2="140" stroke="#555555" stroke-width="2" />
<line x1="685" y1="110" x2="685" y2="140" stroke="#555555" stroke-width="2" />
<rect x="20" y="140" width="110" height="56" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="75" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Enclosure and</text>
<text x="75" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Accessories</text>
<rect x="142" y="140" width="110" height="56" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="197" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Power</text>
<text x="197" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Distribution</text>
<rect x="264" y="140" width="110" height="56" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="319" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Control</text>
<text x="319" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Hardware</text>
<rect x="386" y="140" width="110" height="56" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="441" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Operator</text>
<text x="441" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Interface</text>
<rect x="508" y="140" width="110" height="56" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="563" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Terminations</text>
<text x="563" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">and Wiring</text>
<rect x="630" y="140" width="110" height="56" fill="#fff8e1" stroke="#b36b00" stroke-width="2" />
<text x="685" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Spares and</text>
<text x="685" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Documents</text>
<g font-family="Arial, sans-serif" font-size="10" fill="#444444" text-anchor="middle">
<text x="75" y="222">Enclosure</text><text x="75" y="237">Back panel</text><text x="75" y="252">Fan, heater</text><text x="75" y="267">Thermostat</text>
<text x="197" y="222">Disconnect</text><text x="197" y="237">Fuses, breakers</text><text x="197" y="252">Transformer</text><text x="197" y="267">24 VDC supply</text>
<text x="319" y="222">PLC CPU</text><text x="319" y="237">I/O modules</text><text x="319" y="252">Ethernet switch</text><text x="319" y="267">VFD</text>
<text x="441" y="222">HMI</text><text x="441" y="237">Pushbuttons</text><text x="441" y="252">E-stop</text><text x="441" y="267">Pilot lights</text>
<text x="563" y="222">Terminal blocks</text><text x="563" y="237">DIN rail, duct</text><text x="563" y="252">Wire, ferrules</text><text x="563" y="267">Labels</text>
<text x="685" y="222">Spare fuses</text><text x="685" y="237">Spare relays</text><text x="685" y="252">Licenses</text><text x="685" y="267">Manuals, drawings</text>
</g>
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Each leaf item resolves to one manufacturer part number, a quantity, and one or more tags.</text>
</svg>

**Example**

A multi-level (indented) listing for the operator interface group:

```plaintext
CP-101  Panel Assembly
├── 4.0  Operator Interface (door assembly)
│   ├── 4.1  HMI1      7 in touchscreen HMI, 24 VDC            Qty 1  EA
│   ├── 4.2  PB1       Pushbutton, green, 22.5 mm, 1NO          Qty 1  EA
│   ├── 4.3  PB2       Pushbutton, red, 22.5 mm, 1NC            Qty 1  EA
│   ├── 4.4  ES1       E-stop, 22.5 mm, twist release, 2NC      Qty 1  EA
│   └── 4.5  H1-H3     Pilot light, LED, 24 VDC, 22.5 mm        Qty 3  EA
```

### Anatomy of a BOM Line

Each BOM line is a record. The fields below form a practical template. Not every project needs all of them, but the identification, quantity, and ratings fields are almost always required.

| Field | Description | Why It Matters |
| --- | --- | --- |
| **Item number** | Sequential line identifier | Reference in reviews and purchase orders |
| **Tag / reference designator** | Device tag(s) used on drawings, for example `K1;K2;K3` | Links each physical part to schematics, layouts, and nameplates |
| **Quantity** | Count or length | Drives cost and ordering |
| **Unit of measure (UoM)** | EA, FT, M, LOT, PK, and so on | Prevents mixing feet with meters or each with packs |
| **Description** | Concise functional description | Allows quick human review |
| **Manufacturer** | Manufacturer name | Identifies the source of the part number |
| **Manufacturer part number (MPN)** | Exact orderable catalog number | The one field that defines the part; never leave blank |
| **Key ratings** | Voltage, current, power, frequency, interrupting or short-circuit rating, coil voltage, IP or NEMA Type | Supports design and compliance review |
| **Approvals** | UL Listed or Recognized, cUL, CE, UKCA, hazardous-location marks | Shows eligibility for the intended use and jurisdiction |
| **Supplier and supplier part number** | Distributor and its catalog number | Used for ordering, since distributors may re-number items |
| **Unit cost / extended cost** | Price per unit and quantity multiplied by price | Budgeting and cost tracking |
| **Lead time** | Quoted delivery time | Schedule risk |
| **Location** | Back panel, door, sub-panel, field-mounted | Supports build and inspection |
| **Alternate / approved substitute** | Pre-approved equivalent part number | Reduces schedule risk when a part is unavailable |
| **Lifecycle status** | Active, mature, last-time-buy, obsolete | Maintainability |
| **Spare flag / recommended spare quantity** | Marks spares candidates | Feeds the spares BOM |
| **Revision / note** | Change history reference and remarks | Traceability |

**Key Points**

- The **manufacturer part number** is what defines a part. A description such as "24 V relay" is not a part definition.
- Quantities for tagged devices should equal the number of tags listed. For bulk items (wire, rail, duct), the tag field may be blank or reference a wire list.
- Datasheet-driven ratings in the BOM make design review and compliance checks possible without opening catalogs.

### Device Tagging and Reference Designations

A **reference designator** (tag) is a short, unique alphanumeric identifier assigned to each device. Tags appear on schematics, layout drawings, the BOM, wire numbers, and physical nameplates. When all four agree, a technician can move from a fault on a schematic to the right device in the panel without ambiguity.

Common tag letters differ by standard, region, and company. Standards that address designations include IEC 81346 / IEC 61346 (structuring and reference designations), IEEE 315 (class designation letters), and ASME Y14.44. [Inference] Which letter codes a project uses is usually set by customer specification or company standard rather than by law, so follow the project convention.

| Device | Typical IEC-Style Letter | Typical North American Tag |
| --- | --- | --- |
| Circuit breaker, disconnect | Q | CB, DS |
| Fuse | F | F, FU |
| Contactor | Q or K (varies by standard edition) | M, C, CON |
| Control relay | K | CR |
| Overload relay | F | OL |
| PLC, controller | A or K | PLC |
| Power supply | G | PS |
| Transformer | T | T, XFMR |
| Frequency converter (VFD) | T | VFD |
| Terminal block | X | TB |
| Pushbutton, selector switch | S | PB, SS |
| Pilot light | H | PL, LT |
| Sensor | B | PE, PX, LS (varies) |
| Motor | M | M |

**Tagging rules that prevent BOM errors:**

- One tag identifies one device in the whole panel. Never reuse a tag across drawings.
- Use a consistent sheet-based or location-based prefix scheme when several panels exist (for example `CP101-K3`).
- Multi-pole or multi-section devices (a relay with several contact sets) carry one tag with the contact sets referenced to it, so the BOM counts the device once.
- Spare terminals, spare I/O channels, and reserved panel space should be tagged or noted so they are not mistaken for missing items.

### BOM Categories and Required Data

Grouping the BOM by category makes review, purchasing, and building easier. The table lists typical categories and the data that should accompany each.

| Category | Typical Items | Data to Capture |
| --- | --- | --- |
| **Enclosure and accessories** | Enclosure, back panel, door stops, drawing pocket, mounting feet, gland plates, sun shield | Dimensions, material, NEMA Type or IP code, finish, panel thickness, wall or floor mount |
| **Power distribution and protection** | Main disconnect, fuses and fuse blocks, circuit breakers, surge protective devices, transformers, power distribution blocks | Voltage, current, poles, trip curve or fuse class, interrupting rating, short-circuit current rating (SCCR), listing |
| **Power conversion** | 24 VDC power supplies, UPS, redundancy modules | Input and output ratings, efficiency, derating, mounting orientation |
| **Control** | PLC CPU, I/O modules, communication modules, backplane or bus accessories, memory cards, batteries | Catalog number, firmware or hardware revision where relevant, power consumption, operating temperature |
| **Motor control** | VFDs, soft starters, contactors, overload relays, motor protectors, line and load reactors, EMC filters | Rated power or current, voltage, enclosure Type, SCCR and fuse requirements, cooling requirement |
| **Field interface** | Interposing relays, isolators, signal conditioners, barriers, surge protection for signals | Coil or signal ratings, contact rating, isolation, socket part number |
| **Operator interface** | HMI, pushbuttons, selector switches, pilot lights, E-stops, beacons, door-mounted meters | Size (for example 22.5 mm), contact configuration, voltage, Type or IP rating, color |
| **Safety** | Safety relays, safety PLC modules, light curtains controller, guard-lock interfaces | Safety category or performance level and SIL claims from the datasheet, response time |
| **Networking** | Industrial Ethernet switches, media converters, gateways, SFP modules, patch cords, fiber | Port count and speeds, power, temperature range, redundancy protocol support |
| **Thermal management** | Filter fans, exhaust filters, heaters, thermostats, hygrostats, enclosure coolers | Capacity (W or BTU/h), voltage, enclosure compatibility, rating impact |
| **Terminations and mounting** | DIN rail, terminal blocks, end stops, jumpers, end covers, ground blocks, wire duct and covers | Wire range, voltage and current, color, pack size, rail type |
| **Wiring and identification** | Control and power wire, ferrules, lugs, heat-shrink, cable ties, wire markers, device nameplates, warning labels | Gauge, insulation type, color, temperature and voltage rating, label material and size |
| **Cable and connectors** | Field cable, shielded cable, glands, hubs, plugs, bulkhead connectors | Conductor count and size, shield, gland size, IP or Type rating |
| **Software and licenses** | PLC programming software, HMI runtime licenses, drivers, remote access licenses | License type, seat count, version, term |
| **Spares, consumables, documentation** | Spare fuses, relays, modules; hardware; printed drawings; manuals | Recommended quantities, storage requirement |

**Conductor specification details that belong in the BOM**

Wire is easy to under-specify. Record:

- Gauge (AWG or mm²) and stranding.
- Insulation type and temperature rating, for example MTW or THHN-type insulation in power circuits, and appliance wiring material (AWM) in control circuits, subject to the governing standard and the listing of the panel.
- Voltage rating and color code by function (power, control AC, control DC, grounding, DC common, foreign voltage).
- Whether the wire is single-conductor or cable.

[Inference] Wire type choices depend on the governing code (NFPA 79, UL 508A, IEC 60204-1) and the end customer's specification, so confirm them against the applicable documents.

### Compliance Data in the BOM

The BOM is often part of the evidence that a panel complies with its governing standards. Typical compliance-related content includes:

- **UL 508A (industrial control panels, United States).** A panel shop evaluating a panel under this standard generally uses components that are Listed or Recognized for the intended use, or evaluated as suitable. The BOM records the listing status of each power-circuit component so that the inspector can verify it.
- **Short-circuit current rating (SCCR).** SCCR is the maximum short-circuit current, at a stated voltage, that a component or assembly can withstand safely when protected by specified overcurrent devices. A panel's SCCR is limited by the lowest-rated power-circuit component unless current-limiting protection or tested combinations allow a higher rating, using the methods of UL 508A Supplement SB. The BOM must therefore carry the SCCR or interrupting rating of each relevant component, plus the fuse class or breaker type required upstream.
- **NFPA 70 (NEC) Article 409 and NFPA 79.** These require industrial control panels and industrial machinery electrical equipment to be marked with data including the short-circuit current rating, and require technical documentation, including parts lists, for machinery.
- **CSA C22.2 No. 286 and cUL.** These are the Canadian counterparts for industrial control panels. Component approvals in the BOM should include the Canadian marks when the panel ships to Canada.
- **IEC 60204-1 and IEC 61439.** For machine panels and low-voltage assemblies in IEC jurisdictions, the technical documentation includes parts lists, and component ratings must support the verification of the assembly. CE marking or UKCA marking depends on directives applicable to the product.
- **Hazardous locations.** Devices located in classified areas require marking for the class, division or zone, and group, and the BOM must reflect those certifications.
- **Enclosure Type or IP rating.** Every door-mounted device, gland, hub, and plug must be at least as rated as the enclosure for the panel to claim that rating.

[Inference] The exact documentation and marking requirements differ by edition of each standard, by authority having jurisdiction, and by customer specification. Treat this list as a checklist of topics to confirm, not as a complete legal requirement.

### Quantity Takeoff Methods

**Quantity takeoff** is the process of counting and measuring everything on the drawings to produce BOM quantities. Items fall into three groups:

1. **Discrete tagged items** (PLC modules, relays, breakers). Count the tags. The count must match the quantity.
2. **Derived items** (terminal accessories, end stops, jumpers, labels). Calculate from the tagged items and the terminal schedule.
3. **Bulk and cut-to-length items** (wire, DIN rail, wire duct). Estimate from the layout and wiring drawings, then add waste.

#### Wire Length

The total length to order is:

$$L_{order} = N \cdot L_{avg} \cdot (1 + w)$$

where $N$ is the number of conductors, $L_{avg}$ is the average conductor length including routing through ducts and service loops, and $w$ is the waste allowance (offcuts, rework, and mistakes).

**Example**

A panel has $N = 100$ control conductors with $L_{avg} = 4.5\ \text{ft}$ and a waste allowance of $w = 0.10$:

$$L_{order} = 100 \cdot 4.5 \cdot 1.10 = 495\ \text{ft}$$

**Output**

Order one 500 ft spool of that wire. Each wire color and gauge is calculated separately, because wire is sold per spool and colors are not interchangeable.

#### Terminal Blocks

$$N_{term} = \lceil N_{used} \cdot (1 + s) \rceil$$

where $N_{used}$ is the number of terminal points required by the schedule and $s$ is the spare allowance (commonly 10 to 20% in industry practice). [Inference] The correct spare percentage is often set by customer specification.

**Example**

With $N_{used} = 50$ terminals and $s = 0.20$:

$$N_{term} = \lceil 50 \cdot 1.20 \rceil = 60$$

Add the associated accessories: end stops, end covers, jumpers, partition plates, and labels. Ground terminals are listed separately because they differ in color, type, and function.

#### Spare I/O Capacity

$$s = \frac{N_{avail} - N_{used}}{N_{avail}}$$

**Example**

A 16-point digital input module has 12 points used:

$$s = \frac{16 - 12}{16} = 0.25$$

The module has 25% spare capacity. Providing spare channels, spare module slots, and spare power supply capacity should be a deliberate BOM decision, not an accident.

#### Wire Duct Fill

Wire duct (cable trough) has a recommended maximum fill, commonly about 50% of the internal cross-section as a manufacturer or panel-shop guideline. [Inference] The exact limit depends on the duct manufacturer, the wire bundle, and the thermal conditions.

$$F = \frac{\sum A_{cond}}{A_{duct}}$$

where $A_{cond}$ is the cross-sectional area of each conductor including insulation and $A_{duct}$ is the internal area of the duct. If the fill exceeds the guideline, select a larger duct size, which changes the BOM.

#### Pack Sizes and Rounding

Items are sold in fixed pack sizes. The quantity to order is:

$$Q_{order} = \left\lceil \frac{Q_{req}}{P} \right\rceil \cdot P$$

where $Q_{req}$ is the required quantity and $P$ is the pack size. If 130 ferrules are required and they come in packs of 100, order 200. The purchasing BOM records both the required quantity and the ordered quantity, so that leftover stock can be tracked.

### Example BOM: Small Conveyor Control Panel

The following illustrative BOM is for a 480 VAC, three-phase conveyor panel with a PLC, a VFD, and a touchscreen HMI. Part numbers are omitted for brevity. In a real BOM, the manufacturer and MPN columns are mandatory. Prices are illustrative.

| Item | Category | Tag | Qty | UoM | Description and Key Ratings | Unit Cost | Ext. Cost |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Enclosure | ENC1 | 1 | EA | Enclosure, NEMA 12, carbon steel, 36 x 30 x 12 in, with back panel | $480.00 | $480.00 |
| 2 | Power | DS1 | 1 | EA | Door-mounted disconnect, 30 A, 600 V, NEMA 12 handle | $210.00 | $210.00 |
| 3 | Power | FB1 | 1 | EA | Fuse block, 3-pole, Class J, 30 A, 600 V | $45.00 | $45.00 |
| 4 | Power | F1-F3 | 3 | EA | Fuse, Class J, 25 A, 600 V | $12.00 | $36.00 |
| 5 | Power | T1 | 1 | EA | Control transformer, 750 VA, 480 V primary, 120 V secondary | $140.00 | $140.00 |
| 6 | Power | CB1 | 1 | EA | Supplemental protector, 1-pole, 6 A, 120 VAC | $38.00 | $38.00 |
| 7 | Power | PS1 | 1 | EA | DIN-rail power supply, 120 VAC to 24 VDC, 10 A | $150.00 | $150.00 |
| 8 | Motor control | VFD1 | 1 | EA | VFD, 7.5 kW (10 HP), 480 V, 3-phase, with EMC filter | $1,450.00 | $1,450.00 |
| 9 | Control | PLC1 | 1 | EA | PLC CPU, Ethernet, 24 VDC | $900.00 | $900.00 |
| 10 | Control | DI1 | 1 | EA | Digital input module, 16 points, 24 VDC | $180.00 | $180.00 |
| 11 | Control | DO1 | 1 | EA | Digital output module, 16 points, relay | $220.00 | $220.00 |
| 12 | Control | AI1 | 1 | EA | Analog input module, 4 channels, 4-20 mA | $310.00 | $310.00 |
| 13 | Control | SW1 | 1 | EA | Industrial Ethernet switch, 5 ports, unmanaged | $95.00 | $95.00 |
| 14 | Operator | HMI1 | 1 | EA | HMI, 7 in touchscreen, 24 VDC, front rated Type 12 | $850.00 | $850.00 |
| 15 | Operator | PB1;PB2 | 2 | EA | Pushbutton, 22.5 mm, with contact block (1 green NO, 1 red NC) | $22.00 | $44.00 |
| 16 | Operator | ES1 | 1 | EA | E-stop, 22.5 mm, twist release, 2NC | $48.00 | $48.00 |
| 17 | Operator | H1-H3 | 3 | EA | Pilot light, LED, 24 VDC, 22.5 mm | $26.00 | $78.00 |
| 18 | Interface | K1-K8 | 8 | EA | Interposing relay with socket, 24 VDC coil | $14.00 | $112.00 |
| 19 | Termination | TB1-TB60 | 60 | EA | Terminal block, 2.5 mm², feed-through, gray | $2.10 | $126.00 |
| 20 | Termination | PE1-PE6 | 6 | EA | Ground terminal block, 2.5 mm², green-yellow | $3.50 | $21.00 |
| 21 | Termination | n/a | 1 | LOT | Terminal accessories: end stops, end covers, jumpers | $30.00 | $30.00 |
| 22 | Termination | n/a | 2 | M | DIN rail, 35 x 7.5 mm, steel, 1 m lengths | $12.00 | $24.00 |
| 23 | Termination | n/a | 4 | EA | Wire duct with cover, 2 x 3 in, 6 ft sections | $28.00 | $112.00 |
| 24 | Wiring | n/a | 500 | FT | Control wire, 16 AWG, stranded, 600 V, assorted colors by function | $0.18 | $90.00 |
| 25 | Wiring | n/a | 50 | FT | Power wire, 10 AWG, stranded, 600 V | $0.85 | $42.50 |
| 26 | Wiring | n/a | 1 | KIT | Wire ferrule assortment kit | $38.00 | $38.00 |
| 27 | Wiring | n/a | 1 | LOT | Labels: wire markers, device tags, nameplates, warning labels | $65.00 | $65.00 |
| 28 | Thermal | FAN1 | 1 | EA | Filter fan with exhaust filter, 120 VAC | $120.00 | $120.00 |
| 29 | Thermal | TS1 | 1 | EA | Thermostat, adjustable, NC contact | $30.00 | $30.00 |
| 30 | Enclosure | n/a | 1 | EA | Drawing pocket, door-mounted | $15.00 | $15.00 |

[Inference] A filter fan reduces the ingress protection of an enclosure relative to a sealed design, so the achievable enclosure Type with item 28 depends on the specific product and its listing. Confirm it against the manufacturer's data.

**Output**

Subtotals by category:

| Group | Items | Subtotal |
| --- | --- | --- |
| Enclosure and accessories (including thermal) | 1, 28, 29, 30 | $645.00 |
| Power distribution and conversion | 2 to 7 | $619.00 |
| Motor control | 8 | $1,450.00 |
| Control and networking | 9 to 13 | $1,705.00 |
| Operator interface | 14 to 17 | $1,020.00 |
| Interface relays | 18 | $112.00 |
| Termination and mounting | 19 to 23 | $313.00 |
| Wiring and identification | 24 to 27 | $235.50 |
| **Material subtotal** |  | **$6,099.50** |

### Costing the BOM

The material cost is the sum of the extended costs:

$$C_{total} = \sum_{i=1}^{n} Q_i \cdot C_i$$

where $Q_i$ is the ordered quantity and $C_i$ is the unit cost of line $i$. A contingency allowance for scrap, damaged parts, and small unlisted hardware is applied as:

$$C_{project} = C_{total} \cdot (1 + c)$$

**Example**

With $C_{total} = \$6{,}099.50$ and $c = 0.05$:

$$C_{project} = 6099.50 \cdot 1.05 \approx \$6{,}404.48$$

The result covers material only. Engineering, assembly labor, testing, freight, taxes, and margin are estimated separately. Cost data should record the quote date and validity period, because component pricing can change quickly. [Inference] Lead times and prices vary with market conditions, so treat historical prices in a library as a starting point and refresh them for each quote.

### Substitutions and Alternates

Shortages, obsolescence, and schedule pressure often force substitutions. Each substitution can change ratings, heat dissipation, dimensions, mounting, wiring, and listing. A controlled substitution process uses an **approved alternate** list, where each alternate has been checked for:

- Electrical ratings equal or better (voltage, current, interrupting rating, SCCR contribution).
- Same or better environmental rating (Type, IP, temperature).
- Compatible dimensions and mounting, including space in the layout and clearances for heat.
- Same terminal wire range and torque requirements.
- Matching coil voltage, I/O type, and communication protocol.
- Valid listings or approvals for the installation.
- Unchanged functional behavior (for example, firmware compatibility for PLC modules and drives).
- Heat load that does not invalidate the thermal calculation.

Any substitution that changes a power-circuit component should also trigger a review of the short-circuit current rating of the panel.

### Procurement and Lifecycle Considerations

- **Lead time.** Long-lead items such as PLC modules, drives, custom enclosures, and large transformers can set the project schedule. Flag them in the BOM and order first.
- **Minimum order quantities and pack sizes.** Convert required quantities to orderable units, as described earlier.
- **Unit-of-measure conversions.** Wire may be quoted per 100 ft or per 1000 ft, while the BOM lists feet. Keep conversions explicit to prevent 10x pricing errors.
- **Vendor consolidation.** Grouping lines by supplier reduces shipping cost and paperwork.
- **Authorized sources.** Buy from the manufacturer or authorized distributors to reduce the risk of counterfeit or mislabeled components.
- **Lifecycle status.** Record whether a part is active, mature, in last-time-buy, or obsolete, and review the status at each revision. A PLC platform scheduled for discontinuation may justify a different selection or additional spares.
- **Country-of-origin and domestic-content requirements.** Some projects specify them. Record the origin data where it is required.
- **Firmware and hardware revisions.** Some modules are only compatible with certain firmware or software versions. Record the revision requirement for PLC, communication, and drive components.

### Spare Parts BOM

A spares BOM defines parts kept on site or recommended to the customer. It is typically a deliverable with the panel. Common selection criteria are:

| Criterion | Examples |
| --- | --- |
| **Wear or consumable items** | Fuses, filters, lamps, fan assemblies, batteries |
| **High failure-rate items** | Interposing relays, output relays, power supplies |
| **Long lead time or single source** | PLC CPU, drive, HMI |
| **Critical to production** | A module whose failure stops the process |
| **Low cost relative to downtime** | Terminal accessories, a spare I/O module |

A common practice is to stock one of each unique module type for critical systems and several of the low-cost consumables. [Inference] The correct spares quantity depends on the criticality of the process, failure history, and supply conditions, so it is normally agreed with the owner.

### BOM Workflow

```mermaid
flowchart TD
    A["Design basis and specifications"] --> B["Select components and verify ratings"]
    B --> C["Draw schematics and panel layout in ECAD"]
    C --> D["Assign tags and part data from the ECAD library"]
    D --> E["Generate draft EBOM report"]
    E --> F{"Design review: ratings, SCCR, heat load, spare capacity pass?"}
    F -- "No" --> B
    F -- "Yes" --> G["Release BOM revision for purchase"]
    G --> H["Build purchasing BOM: pack sizes, vendors, lead times"]
    H --> I["Issue purchase orders"]
    I --> J["Receive and verify parts against BOM"]
    J --> K{"Parts match BOM and approved alternates?"}
    K -- "No" --> L["Engineering change: substitution review and update"]
    L --> G
    K -- "Yes" --> M["Fabricate panel from MBOM and drawings"]
    M --> N["Inspection and test"]
    N --> O["Update to as-built BOM and drawings"]
    O --> P["Issue final documentation and spares BOM"]
```

### Relationship to Other Panel Documents

The BOM is only one member of a document set. Each document answers a different question, and they must all agree on tags and part numbers.

| Document | Question It Answers | Link to the BOM |
| --- | --- | --- |
| **Schematic (elementary) diagrams** | How are devices electrically connected? | Source of tags and device counts |
| **Panel layout (back panel and door)** | Where is each device mounted? | Source of dimensions, DIN rail and duct lengths |
| **Wire list / connection list** | What connects to what, with which conductor? | Source of wire quantities, ferrules, and terminals |
| **Terminal schedule** | Which wire lands on which terminal point? | Source of terminal counts and accessories |
| **I/O list** | Which field signal is on which channel? | Source of module counts and spare capacity |
| **Nameplate and label schedule** | What text goes on each label? | Source of label quantities and text |
| **SCCR calculation** | What is the panel short-circuit rating? | Uses component ratings recorded in the BOM |
| **Thermal calculation** | Does the enclosure stay within temperature limits? | Uses device loss data from the BOM |
| **Enclosure schedule** | What enclosure Type, material, and options? | Defines the enclosure and accessory lines |

### Generating and Validating the BOM

Most ECAD packages generate BOM reports directly from tagged symbols with part data attached, then export them to spreadsheets or ERP systems. The quality of the report depends on the **part library**: if each symbol carries a verified manufacturer part number, ratings, and approvals, the BOM is largely generated. If symbols carry free text, the BOM requires manual rework.

Recommended practices:

- Keep a controlled, approved parts library with complete data and datasheet links.
- Add a validation step so the exported BOM is checked automatically before release.
- Store the BOM in a controlled repository with revision history.

**Example**

A short Python script that validates an exported BOM CSV file. It checks for missing part numbers, mismatches between quantity and tag count for items counted in each, duplicate tags, and then totals cost by category. [Inference] Adapt the column names to match the export format of the actual ECAD or ERP system.

```python
import csv
import sys
from collections import Counter, defaultdict
from decimal import Decimal, InvalidOperation

REQUIRED = ["item", "category", "tags", "qty", "uom", "description",
            "mfr", "mfr_pn", "unit_cost"]


def load_bom(path):
    with open(path, newline="", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        missing = [c for c in REQUIRED if c not in (reader.fieldnames or [])]
        if missing:
            raise ValueError("Missing columns: " + ", ".join(missing))
        return list(reader)


def validate(rows):
    errors = []
    tag_seen = Counter()
    for n, row in enumerate(rows, start=2):  # row 1 is the header
        try:
            qty = Decimal(row["qty"])
            cost = Decimal(row["unit_cost"])
        except InvalidOperation:
            errors.append(f"Row {n}: qty or unit_cost is not numeric")
            continue
        if qty <= 0 or cost < 0:
            errors.append(f"Row {n}: qty must be positive and cost non-negative")
        if not row["mfr_pn"].strip():
            errors.append(f"Row {n}: missing manufacturer part number")
        tags = [t.strip() for t in row["tags"].split(";") if t.strip()]
        if row["uom"].strip().upper() == "EA" and tags and len(tags) != qty:
            errors.append(f"Row {n}: qty {qty} does not match {len(tags)} tag(s)")
        for t in tags:
            tag_seen[t] += 1
    for t, count in tag_seen.items():
        if count > 1:
            errors.append(f"Duplicate tag: {t} ({count} times)")
    return errors


def totals(rows):
    by_cat = defaultdict(Decimal)
    for row in rows:
        try:
            by_cat[row["category"]] += Decimal(row["qty"]) * Decimal(row["unit_cost"])
        except InvalidOperation:
            continue
    return by_cat


def main(path):
    rows = load_bom(path)
    errors = validate(rows)
    for e in errors:
        print(e)
    by_cat = totals(rows)
    for cat in sorted(by_cat):
        print(f"{cat:<12}{by_cat[cat]:>10,.2f}")
    print(f"{'TOTAL':<12}{sum(by_cat.values()):>10,.2f}")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

Sample input file `bom.csv` containing deliberate errors:

```plaintext
item,category,tags,qty,uom,description,mfr,mfr_pn,unit_cost
1,Enclosure,ENC1,1,EA,"Enclosure NEMA 12 36x30x12 in with back panel",VendorA,ENC-361230,480.00
2,Protection,F1;F2;F3,3,EA,"Class J fuse 25 A 600 V",VendorB,FUSE-J25,12.00
3,Termination,TB1;TB2;TB3,4,EA,"Terminal block 2.5 mm2",VendorC,,2.10
4,Wiring,,500,FT,"Control wire 16 AWG",VendorD,WIRE-16-BLU,0.18
5,Protection,F3,1,EA,"Spare fuse",VendorB,FUSE-J25,12.00
```

**Output**

```plaintext
Row 4: missing manufacturer part number
Row 4: qty 4 does not match 3 tag(s)
Duplicate tag: F3 (2 times)
Enclosure       480.00
Protection       48.00
Termination       8.40
Wiring           90.00
TOTAL           626.40
```

The script exits with status 1 when errors exist, so it can gate a release step in an automated workflow.

### Revision Control and As-Built Records

BOM revisions must match drawing revisions. Practices that keep the project controlled:

- Assign a revision letter or number to the BOM and show it on every issued copy, together with the drawing revision it corresponds to.
- Maintain a **change log** that records what changed, why, who approved it, and which drawings changed.
- Use an **engineering change** process for any change after release, even a single part number substitution.
- Freeze the **purchasing BOM** at order release. Later changes need a documented delta.
- After build and test, update the BOM to the **as-built** state so that it reflects the parts installed, including field substitutions and added devices.
- Archive the as-built BOM, drawings, firmware and program backups, and the spares BOM as one package for the owner.

### BOM Review Checklist

- Every device on the schematics and layouts appears in the BOM, and every BOM tag appears on the drawings.
- Each tagged line has a unique manufacturer part number and a quantity equal to the tag count.
- Ratings are consistent with the design: voltage, current, coil voltage, I/O type, interrupting rating, and SCCR.
- Listing and approval marks are recorded and suit the installation jurisdiction.
- Enclosure Type or IP rating is matched by door devices, glands, hubs, and plugs.
- Heat losses of all devices are included in the thermal calculation, and cooling equipment appears in the BOM.
- Spare terminals, spare I/O, and spare space are included as designed.
- Wire gauge, insulation type, and color by function are specified, with waste included.
- Bulk items use consistent units, and pack sizes are rounded properly.
- Software, licenses, firmware requirements, and programming cables are included.
- Labels, nameplates, and warning markings are included with text defined.
- Lifecycle status and lead times have been checked, and long-lead items flagged.
- Approved alternates are identified for at-risk items.
- Revision letter, date, and approver are recorded, and the BOM revision matches the drawings.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Listing generic descriptions without a manufacturer part number | Wrong part ordered, procurement delays | Require an MPN on every line |
| BOM and schematics disagree on tags or counts | Parts missing at build, confusion during troubleshooting | Generate the BOM from the ECAD data and run a consistency check |
| Forgetting consumables and hardware (ferrules, labels, end stops, screws, cable ties) | Build stops while waiting for small parts | Include derived and consumable items in the takeoff |
| Ignoring pack sizes and units of measure | Over- or under-ordering, price errors | Record required and ordered quantities and the UoM |
| Not recording SCCR and interrupting ratings | Panel cannot be marked or certified | Capture ratings for all power-circuit components |
| Substituting a part without review | Ratings, dimensions, heat load, or listing no longer valid | Use an approved alternate list and an engineering change process |
| Mixing door devices of lower rating into a high-rated enclosure | Enclosure rating is lost | Specify a rating for every cutout device and fitting |
| Omitting software licenses and cables | Cannot program or commission the system | Add software, licenses, and programming accessories |
| No spares list | Long outages after failures | Deliver a spares BOM tied to criticality |
| Stale lifecycle data | Obsolete parts selected | Review lifecycle status at each revision |
| Not updating to as-built | Documentation no longer matches the installed panel | Update the BOM after the build and any field changes |
| Wire calculated without waste or per-color breakdown | Short spools and mismatched colors | Calculate each wire type and color with a waste factor |

**Key Points**

- A BOM is the controlled list that converts a panel design into purchasable, buildable, inspectable, and maintainable parts.
- The manufacturer part number is the field that defines a part, and tags link each BOM line to the drawings and nameplates.
- Quantities come from three kinds of takeoff: counted tagged devices, derived accessories, and measured bulk items with waste.
- Rating and approval data in the BOM (voltage, current, SCCR, listing, enclosure Type) support design review and compliance.
- Substitutions need a controlled review because they can change ratings, heat load, dimensions, and listings.
- Different BOM versions (engineering, purchasing, manufacturing, as-built, spares) serve different phases and should stay synchronized by revision control.
- Generating the BOM from a well-maintained ECAD parts library, and validating it automatically, reduces errors.
- Requirements and part data vary by project, jurisdiction, and manufacturer, so confirm them against the current standards, specifications, and datasheets.

**Conclusion**

The bill of materials is far more than a shopping list. It is the controlled record that ties each tagged device on the drawings to an orderable part with verified ratings, approvals, cost, and lifecycle status. A disciplined approach starts with a complete, library-driven engineering BOM. It then adds derived and bulk quantities with explicit waste and spare allowances, applies change control to substitutions, and finishes by delivering an as-built BOM and a spares list with the panel. Done well, it shortens procurement and fabrication, supports compliance evidence, and gives maintenance staff accurate information for the life of the system.

**Related Topics**

- Electrical schematic and elementary diagram conventions
- Device tagging, wire numbering, and terminal schedules
- Panel layout and back panel design
- Short-circuit current rating (SCCR) determination for industrial control panels
- UL 508A, NFPA 79, and IEC 60204-1 documentation requirements
- Enclosure ratings (NEMA Types and IP codes)
- Thermal management and cooling calculations
- ECAD part libraries and automated report generation
- Spare parts planning and obsolescence management
- Engineering change control and as-built documentation
- Cost estimating and procurement for control panel projects
- Factory acceptance testing and panel inspection checklists