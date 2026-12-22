## Pneumatic Schematics and ISO 1219 Symbols

<syllabot_broad_topic/>

A pneumatic schematic is a standardized drawing that shows how compressed air (or vacuum) is supplied, conditioned, switched, and consumed by the actuators of a system. It shows function and connectivity, not physical layout. The graphical symbols and drawing rules for such diagrams are defined internationally by ISO 1219 (Fluid power systems and components, graphical symbols and circuit diagrams). Part 1 defines the symbols and Part 2 defines how circuit diagrams are drawn. A designer, integrator, or maintenance technician who can read and write these diagrams can verify what an end-effector will do on power loss, trace faults without disassembly, and specify valves, flow controls, and tubing unambiguously.

### Role in End-Effector Design

- **Design communication:** The schematic is the contract between the mechanical designer, the controls engineer, and the maintenance team.
- **Behavior definition:** Initial positions, fail-safe states, and meter-in or meter-out speed control are visible in the drawing before any hardware exists.
- **Component traceability:** Identification codes tie each symbol to a parts list, a physical label, and a PLC or robot I/O tag.
- **Complex tooling:** Multi-function tools combine grippers, extension cylinders, rotary flippers, vacuum circuits, and tool-changer pass-through. A tool-side valve island carries many such functions, and its diagram must be traceable across the tool changer interface.
- **Safety evidence:** The schematic documents safe states, stored-energy isolation, and redundancy for risk assessment.
- **Troubleshooting:** A correct diagram turns "the gripper is slow" into a short list of testable elements.

**Key Points**

- Symbols describe function, not construction or size. The same symbol covers different manufacturers and mechanical designs.
- Valves are drawn in their rest (initial, de-energized) position unless the diagram states otherwise.
- Every flow path, closed port, and spring in a valve symbol carries meaning, so read the symbol as a state machine.
- Graphical conventions differ slightly between standards and manufacturers, so confirm any unfamiliar symbol against the standard text or the component datasheet.

### Standards Landscape

| Standard | Scope | Relevance |
| --- | --- | --- |
| ISO 1219-1 | Graphical symbols for fluid power components | Basic symbols for valves, actuators, conditioning, and measuring devices |
| ISO 1219-2 | Circuit diagrams | Layout rules, component identification, and documentation practice |
| ISO 5599-3 | Port identification code for five-port directional valves | Numeric port labels (1, 2, 3, 4, 5, 12, 14) |
| ISO 4414 | General rules and safety requirements for pneumatic systems | Safety and documentation expectations |
| ANSI/ASME Y32.10 | US graphic symbols for fluid power diagrams | Largely aligned with ISO 1219-1 but not identical in every symbol |
| IEC 60617 | Graphical symbols for electrical diagrams | Solenoid coils, switches, and sensors in electro-pneumatic documentation |
| IEC 81346 series | Reference designations for objects | Source of many electrical identification letters (for example B for sensors and Y for actuators) |
| IEC 60848 (GRAFCET) | Sequential function specification | Sequence description that accompanies the circuit |
| ISO 13849-1 | Safety-related parts of control systems | Safety architectures drawn into schematics |
| ISO 10218 / ISO/TS 15066 | Robot and collaborative robot safety | Context for end-effector risk assessment |

Verify current editions, because ISO 1219 has been revised over time and symbol details can differ between editions.

### Symbol Construction Rules

#### Geometric Primitives

| Primitive | Typical Meaning |
| --- | --- |
| Square | A switching position of a valve, or a control element such as a regulator |
| Diamond (rhombus) | Fluid conditioning devices such as filters, lubricators, and dryers |
| Circle | Energy conversion (compressors, pumps, motors) and measuring devices |
| Rectangle | Cylinders and some other devices |
| Semicircle | Limited-angle (part-turn) rotary actuators |
| Open triangle | Pneumatic energy, with the apex pointing in the direction of energy flow |
| Filled triangle | Hydraulic energy (not used for pneumatics) |
| Arrow inside a square | Direction of flow in that switching position |
| T-bar | A closed (blocked) port in that position |
| Zigzag | Spring |
| Diagonal arrow through a symbol | Adjustability (for example an adjustable throttle or an adjustable spring) |

Energy flow triangles distinguish medium: an open triangle means pneumatic and a filled triangle means hydraulic. A triangle pointing out of a circle indicates a compressor or pump, and one pointing into a circle indicates a motor.

#### Line Types

| Line | Meaning |
| --- | --- |
| Continuous | Working, supply, and return lines |
| Long dashes | Pilot (control) lines, and drain or bleed lines |
| Dash-dot | Enclosure around a sub-assembly (for example a valve island, a service unit, or a complete gripper) |
| Curved (arc) | Flexible line (hose) |
| Filled dot on a line | Junction (connection) |
| Lines crossing without a dot | No connection |

### Directional Valve Symbols

A directional control valve symbol is a set of adjacent squares. Each square is one switching position, and the number of squares equals the number of positions. Inside each square, arrows show open flow paths and T-bars show closed ports. The designation "N/M" gives the number of ports and the number of positions, so a 5/2 valve has five ports and two positions.

Rules for reading and drawing:

- **Port lines attach to the initial position.** For a spring-return valve this is the square next to the spring. For a three-position spring-centered valve it is the center square.
- **Actuators are drawn at the ends of the symbol.** The square adjacent to an actuator is the position the valve takes when that actuator is active.
- **Port connection points are shared between squares.** Each square shows the same port locations, so you can see how the connections change between positions.
- **Flow arrows show possible direction, not guaranteed flow.** Flow occurs only if pressure is applied.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="100%" role="img" aria-labelledby="valveAnatomyTitle">
<title id="valveAnatomyTitle">Anatomy of a 5/2 Solenoid-Spring Valve Symbol (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Anatomy of a 5/2 Solenoid-Spring Valve Symbol (svg_diagram)</text>
<rect x="200" y="100" width="80" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="280" y="100" width="80" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="300" y1="100" x2="300" y2="78" />
<line x1="340" y1="100" x2="340" y2="78" />
<line x1="300" y1="180" x2="300" y2="202" />
<line x1="320" y1="180" x2="320" y2="202" />
<line x1="340" y1="180" x2="340" y2="202" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="240" y1="180" x2="220" y2="100" marker-end="url(#arA)" />
<line x1="260" y1="100" x2="260" y2="180" marker-end="url(#arA)" />
<line x1="300" y1="100" x2="300" y2="180" marker-end="url(#arA)" />
<line x1="320" y1="180" x2="340" y2="100" marker-end="url(#arA)" />
</g>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="150" y="125" width="50" height="30" />
<line x1="150" y1="155" x2="200" y2="125" />
<polyline points="360,140 368,140 372,128 380,152 388,128 396,152 404,128 408,140 416,140" />
<line x1="416" y1="126" x2="416" y2="154" />
</g>
<g font-size="12" fill="currentColor" text-anchor="middle">
<text x="300" y="72">4</text>
<text x="340" y="72">2</text>
<text x="300" y="218">5</text>
<text x="320" y="218">1</text>
<text x="340" y="218">3</text>
</g>
<g font-size="11" fill="currentColor" text-anchor="middle">
<text x="175" y="172">Y1 (solenoid)</text>
<text x="390" y="172">Return spring</text>
<text x="240" y="200">b: actuated</text>
<text x="330" y="250">a: rest (port lines attach here)</text>
</g>
<g font-size="12" fill="currentColor" text-anchor="middle">
<text x="340" y="282">Each square is one switching position. Two squares mean two positions.</text>
<text x="340" y="300">Arrows show flow paths in each position. Port lines attach to the rest position.</text>
<text x="340" y="318">Rest: 1 to 2, and 4 vented through 5. Y1 actuated: 1 to 4, and 2 vented through 3.</text>
</g>
</svg>

#### Port Identification

| ISO 5599-3 Number | Letter Code (common alternative) | Function |
| --- | --- | --- |
| 1 | P | Supply (pressure) |
| 2 | B (in some catalogs A) | Working port |
| 4 | A (in some catalogs B) | Working port |
| 3 | R (or S) | Exhaust associated with working port 2 |
| 5 | S (or R) | Exhaust associated with working port 4 |
| 12 | Z | Pilot signal that connects 1 to 2 |
| 14 | Y | Pilot signal that connects 1 to 4 |
| 10 | not applicable | Pilot signal that closes flow from 1 (on 3/2 valves) |

Letter assignments for working ports differ between manufacturers and regions, so use the numeric code whenever possible and confirm against the component datasheet.

#### Common Valve Symbols

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" width="100%" role="img" aria-labelledby="valveVariantsTitle">
<title id="valveVariantsTitle">Common Directional Valve Symbols (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Common Directional Valve Symbols (svg_diagram)</text>
<g transform="translate(60,90)" fill="none" stroke="currentColor" stroke-width="2">
<rect x="0" y="0" width="40" height="40" />
<rect x="40" y="0" width="40" height="40" />
<line x1="60" y1="0" x2="60" y2="-20" />
<line x1="60" y1="40" x2="60" y2="60" />
<line x1="20" y1="40" x2="20" y2="0" stroke-width="1.5" marker-end="url(#arB)" />
<g stroke-width="1.5">
<line x1="60" y1="0" x2="60" y2="8" /><line x1="53" y1="8" x2="67" y2="8" />
<line x1="60" y1="40" x2="60" y2="32" /><line x1="53" y1="32" x2="67" y2="32" />
</g>
<rect x="-30" y="10" width="30" height="20" />
<line x1="-30" y1="30" x2="0" y2="10" />
<polyline points="80,20 85,20 88,12 94,28 100,12 106,28 109,20 114,20" />
</g>
<g transform="translate(260,90)" fill="none" stroke="currentColor" stroke-width="2">
<rect x="0" y="0" width="40" height="40" />
<rect x="40" y="0" width="40" height="40" />
<line x1="60" y1="0" x2="60" y2="-20" />
<line x1="50" y1="40" x2="50" y2="60" />
<line x1="70" y1="40" x2="70" y2="60" />
<line x1="60" y1="0" x2="70" y2="40" stroke-width="1.5" marker-end="url(#arB)" />
<line x1="10" y1="40" x2="20" y2="0" stroke-width="1.5" marker-end="url(#arB)" />
<g stroke-width="1.5">
<line x1="50" y1="40" x2="50" y2="32" /><line x1="44" y1="32" x2="56" y2="32" />
<line x1="30" y1="40" x2="30" y2="32" /><line x1="24" y1="32" x2="36" y2="32" />
</g>
<rect x="-30" y="10" width="30" height="20" />
<line x1="-30" y1="30" x2="0" y2="10" />
<polyline points="80,20 85,20 88,12 94,28 100,12 106,28 109,20 114,20" />
</g>
<g transform="translate(470,90)" fill="none" stroke="currentColor" stroke-width="2">
<rect x="0" y="0" width="40" height="40" />
<rect x="40" y="0" width="40" height="40" />
<rect x="80" y="0" width="40" height="40" />
<line x1="50" y1="0" x2="50" y2="-20" />
<line x1="70" y1="0" x2="70" y2="-20" />
<line x1="50" y1="40" x2="50" y2="60" />
<line x1="60" y1="40" x2="60" y2="60" />
<line x1="70" y1="40" x2="70" y2="60" />
<g stroke-width="1.5">
<line x1="10" y1="0" x2="10" y2="40" marker-end="url(#arB)" />
<line x1="20" y1="40" x2="30" y2="0" marker-end="url(#arB)" />
<line x1="100" y1="40" x2="90" y2="0" marker-end="url(#arB)" />
<line x1="110" y1="0" x2="110" y2="40" marker-end="url(#arB)" />
<line x1="50" y1="0" x2="50" y2="8" /><line x1="46" y1="8" x2="54" y2="8" />
<line x1="70" y1="0" x2="70" y2="8" /><line x1="66" y1="8" x2="74" y2="8" />
<line x1="50" y1="40" x2="50" y2="32" /><line x1="46" y1="32" x2="54" y2="32" />
<line x1="60" y1="40" x2="60" y2="32" /><line x1="56" y1="32" x2="64" y2="32" />
<line x1="70" y1="40" x2="70" y2="32" /><line x1="66" y1="32" x2="74" y2="32" />
</g>
<polyline points="0,20 -3,20 -6,12 -11,28 -16,12 -19,28 -22,20" />
<rect x="-52" y="10" width="30" height="20" />
<line x1="-52" y1="30" x2="-22" y2="10" />
<polyline points="120,20 123,20 126,12 131,28 136,12 139,28 142,20" />
<rect x="142" y="10" width="30" height="20" />
<line x1="142" y1="30" x2="172" y2="10" />
</g>
<g font-size="11" fill="currentColor" text-anchor="middle">
<text x="45" y="96">Y1</text>
<text x="245" y="96">Y1</text>
<text x="433" y="96">Y1</text>
<text x="627" y="96">Y2</text>
<text x="126" y="68">2</text>
<text x="126" y="162">1</text>
<text x="326" y="68">2</text>
<text x="310" y="162">1</text>
<text x="330" y="162">3</text>
<text x="520" y="68">4</text>
<text x="540" y="68">2</text>
<text x="518" y="162" font-size="10">5</text>
<text x="530" y="162" font-size="10">1</text>
<text x="542" y="162" font-size="10">3</text>
</g>
<g font-size="12" fill="currentColor" text-anchor="middle">
<text x="102" y="190" font-weight="bold">2/2, normally closed</text>
<text x="302" y="190" font-weight="bold">3/2, normally closed</text>
<text x="530" y="190" font-weight="bold">5/3, closed center</text>
<text x="102" y="206" font-size="11">solenoid, spring return</text>
<text x="302" y="206" font-size="11">solenoid, spring return</text>
<text x="530" y="206" font-size="11">dual solenoid, spring centered</text>
<text x="340" y="236">Closed ports are drawn with a T-bar. Arrows show open flow paths.</text>
<text x="340" y="254">Port lines attach to the rest position (the spring side, or the center square of a 3-position valve).</text>
<text x="340" y="272">A closed-center valve blocks all ports with both solenoids off, but seal leakage still allows drift.</text>
</g>
</svg>

| Valve | Rest-Position Behavior | Typical End-Effector Use |
| --- | --- | --- |
| 2/2 NC | Supply blocked | On/off supply, blow-off pulse |
| 2/2 NO | Supply open | Normally-open shutoff where flow is the safe state |
| 3/2 NC | Supply blocked, working port vented | Single-acting cylinders, vacuum ejector supply |
| 3/2 NO | Supply open to working port | Spring-closing grips released by air, pilot signals |
| 5/2 monostable | One working port pressurized, the other vented | Double-acting cylinders and grippers with a defined power-loss state |
| 5/2 bistable | Holds the last commanded position | Position-memory functions |
| 5/3 closed center | All ports blocked | Stopping mid-stroke (with leakage drift) |
| 5/3 exhaust center | Both working ports vented | Free-floating actuators, safe depressurization |
| 5/3 pressure center | Both working ports pressurized | Force-balanced holds on single-rod cylinders (net force from area difference) |

#### Valve Actuation Symbols

| Actuation | Symbol Appearance | Notes |
| --- | --- | --- |
| Solenoid (direct) | Rectangle with a diagonal line attached to the end of the symbol | Coil identifiers such as Y1 and Y2 appear next to it |
| Solenoid with pneumatic pilot (indirect) | Direct-solenoid pilot stage combined with a pneumatic actuation triangle | Pilot supply can be internal or external (drawn with a dashed line) |
| Pneumatic pilot (pressure applied) | Open triangle at the end of the symbol with a dashed pilot line | Used for pure pneumatic logic and remote switching |
| Spring return | Zigzag at the end of the symbol | Defines the rest position |
| Mechanical (roller, plunger) | Dedicated operator symbols, for example a small circle for a roller | Cam or workpiece actuated limit valves |
| Manual operation | General manual symbol plus specific variants for push button, lever, pedal | Setup, override, and test functions |
| Detent (latching) | Latch mark at the actuator | Holds a position until released |

### Actuator and Control Component Symbols

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="100%" role="img" aria-labelledby="symLibTitle">
<title id="symLibTitle">Actuator and Flow Component Symbols (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Actuator and Flow Component Symbols (svg_diagram)</text>
<g transform="translate(40,70)" fill="none" stroke="currentColor" stroke-width="2">
<rect x="0" y="0" width="140" height="40" />
<line x1="20" y1="0" x2="20" y2="40" stroke-width="4" />
<line x1="20" y1="20" x2="190" y2="20" stroke-width="3" />
<line x1="10" y1="40" x2="10" y2="62" />
<line x1="125" y1="40" x2="125" y2="62" />
</g>
<g transform="translate(300,70)" fill="none" stroke="currentColor" stroke-width="2">
<rect x="0" y="0" width="140" height="40" />
<line x1="20" y1="0" x2="20" y2="40" stroke-width="4" />
<line x1="20" y1="20" x2="190" y2="20" stroke-width="3" />
<polyline points="26,8 34,8 38,2 46,14 54,2 62,14 70,2 78,14 86,2 94,14 102,2 110,14 118,2 126,8 136,8" stroke-width="1.5" />
<line x1="10" y1="40" x2="10" y2="62" />
<line x1="125" y1="0" x2="125" y2="-12" />
<polygon points="119,-12 131,-12 125,-22" />
</g>
<g font-size="11" fill="currentColor" text-anchor="middle">
<text x="110" y="150">Double-acting cylinder, single rod</text>
<text x="370" y="150">Single-acting cylinder, spring return</text>
<text x="50" y="140" font-size="10">cap port</text>
<text x="165" y="140" font-size="10">rod-end port</text>
<text x="425" y="140" font-size="10">vent</text>
</g>
<g transform="translate(30,215)" fill="none" stroke="currentColor" stroke-width="2">
<line x1="0" y1="0" x2="80" y2="0" />
<path d="M28,-12 Q40,4 52,-12" />
<path d="M28,12 Q40,-4 52,12" />
<line x1="22" y1="14" x2="58" y2="-14" stroke-width="1.5" marker-end="url(#arC)" />
</g>
<g transform="translate(170,215)" fill="none" stroke="currentColor" stroke-width="2">
<line x1="0" y1="0" x2="36" y2="0" />
<path d="M52,-8 L36,0 L52,8" />
<circle cx="46" cy="0" r="5" />
<line x1="51" y1="0" x2="80" y2="0" />
</g>
<g transform="translate(320,215)"><g fill="none" stroke="currentColor" stroke-width="2">
<line x1="0" y1="0" x2="120" y2="0" />
<path d="M50,-12 Q60,4 70,-12" />
<path d="M50,12 Q60,-4 70,12" />
<line x1="46" y1="14" x2="74" y2="-14" stroke-width="1.5" marker-end="url(#arC)" />
<path d="M24,0 L24,-34 L52,-34 M67,-34 L96,-34 L96,0" />
<path d="M68,-42 L52,-34 L68,-26" />
<circle cx="62" cy="-34" r="5" />
<circle cx="24" cy="0" r="2.5" fill="currentColor" stroke="none" />
<circle cx="96" cy="0" r="2.5" fill="currentColor" stroke="none" />
</g>
</g><g transform="translate(520,200)" fill="none" stroke="currentColor" stroke-width="2">
<line x1="0" y1="-15" x2="0" y2="0" />
<polygon points="-6,0 6,0 0,12" />
</g>
<g transform="translate(580,215)" fill="none" stroke="currentColor" stroke-width="2">
<line x1="0" y1="0" x2="16" y2="0" />
<polygon points="40,-16 64,0 40,16 16,0" />
<line x1="64" y1="0" x2="80" y2="0" />
<line x1="40" y1="-16" x2="40" y2="16" stroke-dasharray="3 2" stroke-width="1.5" />
</g>
<g font-size="11" fill="currentColor" text-anchor="middle">
<text x="70" y="258">Adjustable throttle</text>
<text x="210" y="258">Check valve</text>
<text x="380" y="258">One-way flow control</text>
<text x="520" y="258">Exhaust</text>
<text x="620" y="258">Filter</text>
<text x="210" y="274" font-size="10">free flow left to right</text>
<text x="380" y="274" font-size="10">free flow left to right, throttled right to left</text>
</g>
<g font-size="12" fill="currentColor" text-anchor="middle">
<text x="340" y="302">Check valve: the ball sits in a V-shaped seat that opens in the free-flow direction.</text>
<text x="340" y="320">Illustrative redraws for teaching: consult ISO 1219-1 for the normative symbols.</text>
</g>
</svg>

#### Actuator Symbols

| Component | Symbol Elements | Notes |
| --- | --- | --- |
| Single-acting cylinder, spring return | Rectangle, piston line, rod, zigzag spring in the spring chamber, one pressure port, one vent | Spring chamber is vented to atmosphere |
| Double-acting cylinder | Rectangle, piston line, rod, two ports | Different effective areas on each side are not shown, only implied by the rod |
| Cylinder with adjustable cushioning | Small rectangles on the piston side of each cushioned end, with an adjustment arrow | Cushioning is drawn per end |
| Part-turn rotary actuator | Semicircle with ports, open energy triangles for a double-acting type | Angle and torque are given in annotations |
| Pneumatic motor (continuous) | Circle with open energy triangle(s) pointing in | One or two flow directions |
| Gripper | Often shown as a dash-dot enclosure around a double-acting cylinder, or as the manufacturer's dedicated symbol | Document jaw function in a note or parts list |

#### Control and Conditioning Components

| Component | Symbol Elements | End-Effector Relevance |
| --- | --- | --- |
| Throttle (adjustable) | Two arcs forming a constriction on the line, with a diagonal arrow | Speed adjustment |
| One-way flow control | Adjustable throttle in parallel with a check valve | Meter-out speed control at actuator ports |
| Check valve | Ball in a V-shaped seat, optionally with a spring | Prevent backflow, preserve gripper force |
| Pilot-operated check valve | Check valve with a dashed pilot line | Hold air in a chamber until pilot pressure is applied |
| Shuttle valve (OR) | Two inlets, one outlet, ball shown between them | Combine two control signals |
| Dual-pressure valve (AND) | Two inlets, one outlet, flow only when both are pressurized | Interlock logic |
| Quick exhaust valve | Combined check/shuttle-type element with an exhaust port | Faster stroke on the exhausting side |
| Pressure regulator (adjustable, relieving) | Square with a flow arrow, adjustable spring, dashed pilot from the outlet, exhaust path | Set grip force and contact force |
| Pressure relief valve | Normally closed square with spring and pilot from the inlet | Overpressure protection |
| Sequence valve | Square opened by pilot pressure | Pressure-dependent sequencing |
| Filter | Diamond with a dashed line | Particle and condensate removal |
| Lubricator | Diamond with a lubricator marking | Only where the components require lubricated air |
| Service unit (filter-regulator, with lubricator if used) | Dash-dot enclosure or a simplified combined symbol | Local air preparation at the tool |
| Pressure gauge | Circle with a pointer | Setup and commissioning |
| Pressure switch or sensor | Pressure-sensing element linked to an electrical contact or transducer | Confirm supply or vacuum level |
| Silencer | Exhaust symbol combined with a silencer marking | Noise reduction on exhaust ports |
| Receiver (buffer volume) | Closed vessel with ports | Local pressure stabilization |
| Vacuum generator (ejector) | Dedicated ISO 1219-1 symbol, often reproduced in manufacturer datasheets | Vacuum grippers [Verify: confirm the exact graphic against the standard or datasheet] |
| Suction cup | Cup outline over the vacuum port | Vacuum gripping |
| Quick coupling | Two halves, connected or disconnected states, with or without check valves | Tool changer and external connections |
| Rotary connection (rotary union) | Dedicated symbol with passage count | Continuous-rotation tooling |

### Circuit Diagram Conventions (ISO 1219-2)

#### Layout

- **Energy flow direction:** Draw the energy source at the bottom or left, and actuators at the top or right, so that energy flows upward or rightward. Signal flow is drawn from sensing and input elements toward final control elements.
- **Initial position:** Show valves in their rest position and actuators in their starting position, with energy supplied, unless the diagram states otherwise. For bistable valves, state the assumed initial position in a note.
- **Level separation:** Keep actuators, final control valves, ancillary elements, and energy supply at distinct levels where possible.
- **Junctions:** Use a filled dot for a connection. Lines that cross without a dot are not connected.
- **Enclosures:** Use dash-dot outlines to group components that belong to one physical unit, such as a valve island, a service unit, or a purchased gripper.
- **Labeling:** Mark valve ports with their port numbers, and mark lines with sizes or data where relevant.

#### Component Identification

ISO 1219-2 gives a system for assigning identification codes to components so that the diagram, parts list, and hardware agree. A widely used scheme, shown in much training and documentation material, is circuit number, letter code, and sequence number.

| Item | Example ID | Meaning |
| --- | --- | --- |
| Energy supply and air preparation | 0Z1, 0Z2 | Circuit 0 (supply), element 1, element 2 |
| Actuators | 1A1, 2A1 | Circuit 1 actuator 1, circuit 2 actuator 1 |
| Final control (directional) valve | 1V1 | Valve that drives actuator 1A1 |
| Ancillary valves (flow controls, check valves) | 1V2, 1V3 | Further valves associated with circuit 1 |
| Sensors | 1B1, 1B2 | End-position sensors on 1A1 (letters vary by company standard) |
| Solenoid coils | 1Y1 | Coil on valve 1V1 |

[Verify: the complete letter-code table and the electrical device letters against the current edition of ISO 1219-2 and the company standard in use. The letters B and Y for electrical devices follow IEC 81346-style practice, and some documentation uses other letters.]

An older numbering convention is still common in textbooks and legacy documentation:

- The circuit number comes first, followed by a decimal and a component number.
- The actuator is typically .0, and the final control valve is typically .1.
- Signal elements that act on the advance stroke carry even numbers (.2, .4) and those that act on the return stroke carry odd numbers (.3, .5).
- Ancillary elements between a valve and an actuator carry .01, .02, and so on.
- The energy supply is typically 0.1.

#### Worked Circuit: Double-Acting Cylinder with Meter-Out Control

The circuit below drives a double-acting cylinder through a 5/2 solenoid-spring valve. Each cylinder port carries a one-way flow control valve whose check element lets air flow freely into the cylinder chamber and whose throttle restricts air leaving it. This arrangement is called meter-out control. It throttles the exhaust so that the chamber being filled stays at full pressure and the opposing chamber acts as an air cushion, which gives stable speed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 530" width="100%" role="img" aria-labelledby="circuitTitle">
<title id="circuitTitle">Double-Acting Cylinder Circuit with Meter-Out Control (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Double-Acting Cylinder Circuit with Meter-Out Control (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="130" y="50" width="310" height="44" />
<line x1="150" y1="50" x2="150" y2="94" stroke-width="4" />
<line x1="150" y1="72" x2="500" y2="72" stroke-width="3" />
<line x1="140" y1="94" x2="140" y2="115" />
<line x1="420" y1="94" x2="420" y2="115" />
</g>
<g transform="translate(140,235) rotate(-90)"><g fill="none" stroke="currentColor" stroke-width="2">
<line x1="0" y1="0" x2="120" y2="0" />
<path d="M50,-12 Q60,4 70,-12" />
<path d="M50,12 Q60,-4 70,12" />
<line x1="46" y1="14" x2="74" y2="-14" stroke-width="1.5" marker-end="url(#arF)" />
<path d="M24,0 L24,-34 L52,-34 M67,-34 L96,-34 L96,0" />
<path d="M68,-42 L52,-34 L68,-26" />
<circle cx="62" cy="-34" r="5" />
<circle cx="24" cy="0" r="2.5" fill="currentColor" stroke="none" />
<circle cx="96" cy="0" r="2.5" fill="currentColor" stroke="none" />
</g>
</g><g transform="translate(420,235) rotate(-90)"><g fill="none" stroke="currentColor" stroke-width="2">
<line x1="0" y1="0" x2="120" y2="0" />
<path d="M50,-12 Q60,4 70,-12" />
<path d="M50,12 Q60,-4 70,12" />
<line x1="46" y1="14" x2="74" y2="-14" stroke-width="1.5" marker-end="url(#arF)" />
<path d="M24,0 L24,-34 L52,-34 M67,-34 L96,-34 L96,0" />
<path d="M68,-42 L52,-34 L68,-26" />
<circle cx="62" cy="-34" r="5" />
<circle cx="24" cy="0" r="2.5" fill="currentColor" stroke="none" />
<circle cx="96" cy="0" r="2.5" fill="currentColor" stroke="none" />
</g>
</g><g fill="none" stroke="currentColor" stroke-width="2">
<polyline points="320,300 320,270 140,270 140,235" />
<polyline points="360,300 360,270 420,270 420,235" />
<rect x="220" y="300" width="80" height="80" />
<rect x="300" y="300" width="80" height="80" />
<line x1="320" y1="380" x2="320" y2="400" />
<line x1="360" y1="380" x2="360" y2="400" />
<line x1="340" y1="380" x2="340" y2="454" />
<polygon points="314,400 326,400 320,412" />
<polygon points="354,400 366,400 360,412" />
<rect x="170" y="325" width="50" height="30" />
<line x1="170" y1="355" x2="220" y2="325" />
<polyline points="380,340 388,340 392,328 400,352 408,328 416,352 424,328 428,340 436,340" />
<line x1="436" y1="326" x2="436" y2="354" />
<circle cx="340" cy="460" r="6" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<line x1="260" y1="380" x2="240" y2="300" marker-end="url(#arD)" />
<line x1="280" y1="300" x2="280" y2="380" marker-end="url(#arD)" />
<line x1="320" y1="300" x2="320" y2="380" marker-end="url(#arD)" />
<line x1="340" y1="380" x2="360" y2="300" marker-end="url(#arD)" />
</g>
<g font-size="12" fill="currentColor">
<text x="122" y="76" text-anchor="end">1A1</text>
<text x="160" y="180">1V2</text>
<text x="440" y="180">1V3</text>
<text x="222" y="294">1V1</text>
<text x="195" y="319" text-anchor="middle">1Y1</text>
<text x="314" y="292" text-anchor="end">4</text>
<text x="366" y="292">2</text>
<text x="314" y="398" text-anchor="end">5</text>
<text x="366" y="398">3</text>
<text x="346" y="430">1</text>
<text x="352" y="464">0Z1 compressed air source</text>
</g>
<g font-size="12" fill="currentColor" text-anchor="middle">
<text x="340" y="495">Initial position: 1Y1 de-energized, spring-returned valve, cylinder retracted.</text>
<text x="340" y="513">Meter-out: 1V2 and 1V3 throttle the air leaving each chamber and pass inflow freely.</text>
</g>
</svg>

Reading the circuit:

1. **Supply:** Air from 0Z1 enters port 1 of valve 1V1.
2. **Rest position (1Y1 off):** The spring holds the valve in the rest position, which connects 1 to 2 and 4 to 5. Port 2 feeds the rod-end chamber of 1A1 through the free-flow check in 1V3. The cap-end chamber exhausts through the throttle in 1V2, then through ports 4 and 5. The cylinder stays retracted.
3. **Actuated (1Y1 on):** The valve shifts to connect 1 to 4 and 2 to 3. Port 4 feeds the cap-end chamber through the free-flow check in 1V2. The rod-end chamber exhausts through the throttle in 1V3, so the piston extends at a speed set by 1V3.
4. **Retraction:** On de-energizing 1Y1, the spring returns the valve, and the speed is set by the throttle in 1V2.
5. **Power loss:** The spring returns the valve to the rest position, so the cylinder retracts.
6. **Air loss:** The cylinder is unpowered. The circuit offers no holding force on air loss, so a design that needs one must add a pilot-operated check valve, a rod lock, or a spring-based actuator.

```mermaid
flowchart TD
    A["Identify energy source and air preparation"] --> B["Locate final control valves and read rest positions"]
    B --> C["Trace working lines from valve ports to actuators"]
    C --> D["Identify ancillary elements: flow controls, check valves, regulators"]
    D --> E["Determine the initial state of each actuator"]
    E --> F["Energize each actuation input and trace the new flow paths"]
    F --> G{"Safe state on loss of power or air?"}
    G -->|"No"| H["Flag design issue: add spring return, lock, or check valve"]
    G -->|"Yes"| I["Cross-check IDs against parts list, PLC tags, and physical labels"]
    H --> I
```

### Annotating Circuits with Engineering Data

A schematic is only as useful as the data attached to it. A parts list tied to the identification codes normally carries bore, stroke, rod diameter, valve type and flow rating, voltage, thread, tubing size, and setting values. The same data lets a reviewer check the design against first-principles equations.

For a double-acting cylinder with bore $D$, rod diameter $d$, stroke $s$, supply gauge pressure $P$, and mechanical efficiency $\eta$:

$$F_{ext} = P \cdot \frac{\pi D^2}{4} \cdot \eta$$



$$V_{cycle} = \left[\frac{\pi D^2}{4} + \left(\frac{\pi D^2}{4} - \frac{\pi d^2}{4}\right)\right] s \cdot \frac{P + P_{atm}}{P_{atm}}$$



$$Q_{ANR} = A \, v \cdot \frac{P + P_{atm}}{P_{atm}}$$

Here $Q_{ANR}$ is the free-air flow the valve and tubing must deliver at the mean piston speed $v$ through the piston area $A$.

**Example**

Cylinder 1A1 is annotated as a round-body cylinder with a 20 mm bore, 8 mm rod, and 50 mm stroke at 6 bar gauge, with $\eta = 0.85$ and a required extension time of 0.3 s.

- Piston area: $A = \pi \cdot 20^2 / 4 = 314.2\ \text{mm}^2$
- Rod-side annulus: $314.2 - \pi \cdot 8^2 / 4 = 263.9\ \text{mm}^2$
- Extension force: $6 \times 10^5 \times 3.142 \times 10^{-4} \times 0.85 \approx 160\ \text{N}$
- Compression ratio: $(6 + 1.013)/1.013 \approx 6.92$
- Air per cycle: $(314.2 + 263.9) \times 50 = 28{,}905\ \text{mm}^3 = 0.0289\ \text{L}$, so $V_{cycle} \approx 0.0289 \times 6.92 \approx 0.200\ \text{L}$
- Mean speed: $0.05\ \text{m} / 0.3\ \text{s} = 0.167\ \text{m/s}$
- Flow at line pressure: $3.142 \times 10^{-4}\ \text{m}^2 \times 0.167\ \text{m/s} \approx 5.2 \times 10^{-5}\ \text{m}^3/\text{s} \approx 3.14\ \text{L/min}$
- Free-air flow: $3.14 \times 6.92 \approx 21.7\ \text{L/min}$, or about 33 L/min with a 1.5 margin factor

The valve 1V1 and the tubing must support at least this flow without limiting speed. Treat these figures as first-pass estimates and verify them with the manufacturer's flow data and a stroke-time measurement.

### Schematics as Data: A Connectivity Check

Modern fluid-power CAD tools store schematics as netlists. The same idea can be applied in a small script to catch drafting errors, such as a forgotten port connection, before parts are ordered. The script below describes the circuit above as components, ports, and nets, and runs a basic design-rule check (DRC). It verifies connectivity only. It cannot detect a reversed flow-control orientation, because the netlist carries no flow direction.

```python
from collections import Counter

COMPONENTS = {
    "0Z1": ["P"],
    "1V1": ["1", "2", "3", "4", "5"],
    "1V2": ["V", "C"],        # V = valve side, C = cylinder side
    "1V3": ["V", "C"],
    "1A1": ["cap", "rod"],
}

NETS = {
    "supply": ["0Z1.P", "1V1.1"],
    "to_cap": ["1V1.4", "1V2.V"],
    "cap":    ["1V2.C", "1A1.cap"],
    "to_rod": ["1V1.2", "1V3.V"],
    "rod":    ["1V3.C", "1A1.rod"],
}

VENTS = {"1V1.3", "1V1.5"}    # exhaust ports open to atmosphere


def drc(nets, vents):
    all_ports = {f"{c}.{p}" for c, ports in COMPONENTS.items() for p in ports}
    usage = Counter(p for members in nets.values() for p in members)
    problems = []
    for port in sorted(all_ports):
        count = usage.get(port, 0)
        if port in vents and count:
            problems.append(f"{port}: declared as vent but also connected")
        elif port not in vents and count == 0:
            problems.append(f"{port}: unconnected")
        elif count > 1:
            problems.append(f"{port}: appears in {count} nets")
    for port in sorted(set(usage) - all_ports):
        problems.append(f"{port}: unknown port")
    return len(all_ports), problems


def report(nets):
    total, problems = drc(nets, VENTS)
    if not problems:
        print(f"DRC passed: {total} ports, {len(nets)} nets, {len(VENTS)} vents")
    else:
        print(f"DRC FAILED ({len(problems)} problems)")
        for p in problems:
            print(f"  {p}")


report(NETS)
broken = {name: members for name, members in NETS.items() if name != "rod"}
report(broken)
```

**Output**

```text
DRC passed: 12 ports, 5 nets, 2 vents
DRC FAILED (2 problems)
  1A1.rod: unconnected
  1V3.C: unconnected
```

### Linking the Schematic to Controller Tags

The identification codes should appear in the PLC or robot I/O configuration so that a technician can move between drawing, hardware, and code without translation. The IEC 61131-3 Structured Text program below drives the circuit above. It extends 1A1 on a start command, waits for the extended sensor, dwells, retracts, and faults on a movement timeout. De-energizing 1Y1 on a fault lets the valve spring return the cylinder to its rest position.

```pascal
PROGRAM PRG_Cyl1A1
VAR
    xStart      AT %IX0.0 : BOOL;   // start command
    xRetracted  AT %IX0.1 : BOOL;   // sensor 1B1, retracted end
    xExtended   AT %IX0.2 : BOOL;   // sensor 1B2, extended end
    xReset      AT %IX0.3 : BOOL;   // fault reset
    xValve1Y1   AT %QX0.0 : BOOL;   // solenoid 1Y1 on valve 1V1
    iStep       : INT := 0;
    tDwell      : TON;
    tMove       : TON;
    xFault      : BOOL;
END_VAR

// Movement supervision during extend (step 10) and retract (step 30)
tMove(IN := ((iStep = 10) OR (iStep = 30)) AND NOT xFault, PT := T#2S);
IF tMove.Q THEN
    xFault := TRUE;
END_IF;
IF xReset THEN
    xFault := FALSE;
    iStep  := 0;
END_IF;

tDwell(IN := (iStep = 20), PT := T#500MS);

CASE iStep OF
    0:  IF xStart AND xRetracted AND NOT xFault THEN iStep := 10; END_IF;
    10: IF xExtended THEN iStep := 20; END_IF;
    20: IF tDwell.Q THEN iStep := 30; END_IF;
    30: IF xRetracted THEN iStep := 0; END_IF;
END_CASE;

// 1Y1 on: 1V1 shifts, 1A1 extends. 1Y1 off: spring return, 1A1 retracts.
xValve1Y1 := ((iStep = 10) OR (iStep = 20)) AND NOT xFault;
END_PROGRAM
```

Behavior varies by PLC platform and I/O addressing scheme. The safe-state decision, here retract on fault, must come from a risk assessment and not from the schematic alone.

### Representing Valve Islands and Tool-Side Components

On an end-effector, valves are usually grouped on a valve island and the air path crosses a tool changer. The schematic must make both visible.

- **Valve island:** Draw each valve station with its normal symbol inside a dash-dot enclosure labeled with the island ID. Add the shared supply, exhaust, and pilot connections, and include station numbers. Sandwich plates (for example local flow controls or pressure regulators) belong between the valve and its working ports in the drawing.
- **Tool changer interface:** Draw the master and tool sides as a coupling or connector, number each air passage, and show where signals and the fieldbus cross. A technician must be able to trace each passage from the robot-side supply to the tool-side port.
- **Rotary connections:** Mark the passage count on the rotary connection symbol, and note its flow rating where flow is limiting.
- **Mapping table:** Keep a table that ties station, valve ID, coil, controller address, and function together.

| Station | Valve ID | Coil | Output Address | Function |
| --- | --- | --- | --- | --- |
| 1 | 1V1 (5/2 monostable) | 1Y1 | %QX0.0 | Gripper close |
| 2 | 2V1 (5/2 bistable) | 2Y1 / 2Y2 | %QX0.1 / %QX0.2 | Tool extend / retract |
| 3 | 3V1 (3/2 NC) | 3Y1 | %QX0.3 | Vacuum ejector supply |
| 4 | 4V1 (3/2 NC) | 4Y1 | %QX0.4 | Vacuum blow-off |

The addresses are illustrative. Use the actual process-data mapping of the valve terminal.

### Typical End-Effector Circuits and Their Key Symbols

| Circuit | Key Symbols | Design Point |
| --- | --- | --- |
| Parallel gripper, defined power-loss state | Double-acting cylinder, 5/2 monostable solenoid-spring valve, meter-out flow controls | Spring return determines whether the gripper opens or closes on power loss |
| Parallel gripper, hold on air loss | Double-acting cylinder, 5/2 valve, pilot-operated or standard check valves, or a spring-assisted gripper | Check valve leakage means holding is limited in time |
| Spring-closed gripper | Single-acting cylinder with spring, 3/2 valve | Air opens, spring closes, so the grip is held when air is lost |
| Tool extension with soft contact | Double-acting cylinder, 5/2 valve, pressure regulator in the extend line | Regulator sets contact force |
| Rotary flipper | Part-turn rotary actuator, 5/2 or 5/3 valve, exhaust flow controls | Throttle exhaust to limit end-stop impact |
| Vacuum gripper with release | Ejector, 3/2 supply valve, 3/2 blow-off valve with throttle, vacuum switch, filter | Blow-off throttle sets the release pulse |
| Tool changer lock | Locking cylinder, 5/2 valve, pilot-operated checks, pressure switch | Lock confirmation is read through a pressure switch or sensor |
| Dual-pressure gripping | Two regulators, 3/2 or 5/2 valve selection | Regulator plates or separate regulators set each grip level |

### Common Drafting and Reading Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Valve drawn in the actuated position without a note | Reader assumes the wrong initial state | Draw in the rest position, or add an explicit note |
| Port numbers missing or mixed (letters on one drawing, numbers on another) | Misplumbed tubing | Use one scheme and put numbers at every valve port |
| One-way flow control drawn in the wrong orientation | Throttle acts on the wrong stroke | Check the check-valve arrow against the intended flow direction |
| Exhaust ports and silencers omitted | Exhaust restriction and noise are overlooked | Draw every exhaust and its silencer or flow control |
| Crossing lines drawn like junctions | Reader assumes a connection | Use junction dots only for connections |
| Components without identification codes | Parts list, label, and PLC tag cannot be matched | Assign an ID to every component and carry it through all documents |
| Safe state not stated | Hazard review cannot confirm behavior | Annotate the power-loss and air-loss state of each actuator |
| Schematic not updated after a change | Maintenance works from wrong information | Version-control the drawing and revise it with every tool change |
| Mixing standards (ISO and ANSI symbols) without a legend | Misread symbols | Declare the standard in the title block and add a legend for exceptions |

### Using the Schematic for Commissioning and Troubleshooting

| Symptom | What to Check in the Schematic |
| --- | --- |
| Cylinder moves the wrong way | Which valve port feeds which chamber, and the coil-to-valve mapping |
| Speed does not respond to the throttle | Flow-control orientation, check valve direction, other restrictions in the line |
| Extension fast, retraction slow (or the reverse) | Which side carries the throttle, and whether quick exhaust is fitted |
| Coil energizes but nothing moves | Pilot supply path, exhaust path, supply pressure at port 1 |
| Gripper drops a part on air loss | Presence and direction of check valves, or the spring configuration |
| Pressure at the tool is low | Regulator setting, tubing and fittings in the supply path, pressure zones |
| Valve island station does nothing | Station-to-address map and coil identifiers |

### Safety Considerations

- **State on power loss and air loss:** Each actuator's behavior must be visible and deliberate. A dropped payload, an unexpected gripper opening, or an unintended tool extension can all be hazards.
- **Stored energy:** The circuit should show a lockable shutoff and exhaust (dump) valve, so that pressure can be removed and verified as zero before maintenance.
- **Soft start:** Where sudden actuator motion on air restoration is hazardous, include a soft-start valve in the diagram.
- **Safety functions:** A standard valve symbol does not make a component safety-rated. Where a pneumatic function contributes to a safety function, draw the required redundancy and monitoring and state the performance level under ISO 13849-1.
- **Manual overrides:** Document where valve overrides exist and how they are controlled in production, because they can bypass control logic.
- **Documentation duty:** Keep circuit diagrams current, because safety and maintenance standards expect accurate technical documentation. Confirm exact documentation clauses in ISO 4414 and the applicable machinery regulations.
- **Collaborative applications:** Force and speed limits drawn into the circuit still need verification by measurement under ISO 10218 and ISO/TS 15066.

### Tools and Documentation Practice

- **Fluid power CAD:** Dedicated tools such as FluidSIM, Automation Studio, and EPLAN Fluid provide ISO symbol libraries, parts-list generation, and simulation of simple circuits.
- **Symbol libraries:** Manufacturers publish symbol files for their components. Check that imported symbols conform to ISO 1219-1 and that identification codes follow the project convention.
- **Document set:** A complete pneumatic documentation package typically contains the circuit diagram, the parts list, a sequence description or GRAFCET, the electrical diagram with IEC 60617 symbols, and a valve-island map.
- **Revision control:** Store diagrams with version numbers and change notes, and keep the revision aligned with the installed hardware.
- **Cross-references:** Add sheet and location references so that signals, valves, and coils in separate drawings can be traced.

**Conclusion**

Pneumatic schematics built on ISO 1219 give an end-effector design a precise, readable specification. Valve symbols encode positions, ports, flow paths, and actuation. Circuit conventions fix initial states, layout, and component identification. Together they make speed control, fail-safe behavior, and pressure zoning visible before assembly, and they link the physical tool to its parts list and controller tags. Sound practice means drawing valves in their rest position, numbering every port and component consistently, stating the safe state of each actuator, annotating data for first-principles checks, keeping the drawing in step with the hardware, and verifying the real behavior on the tool against what the schematic claims.

**Related Topics**

- Pneumatic cylinders and rotary actuators
- Directional valves and valve islands
- Pressure regulation and flow control
- Fittings, tubing, and pneumatic plumbing
- Vacuum generators, ejectors, and vacuum circuits
- Electro-pneumatic control: relay, PLC, and fieldbus integration
- GRAFCET and sequence documentation for pneumatic tooling
- IEC 60617 electrical symbols for solenoids, sensors, and switches
- Safety-rated pneumatic circuits under ISO 13849-1
- Tool changer air and signal pass-through documentation
- Fluid power simulation and schematic CAD tools