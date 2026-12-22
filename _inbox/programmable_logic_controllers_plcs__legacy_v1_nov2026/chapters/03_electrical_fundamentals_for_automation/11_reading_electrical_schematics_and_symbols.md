## Reading Electrical Schematics and Symbols


### Overview

An electrical schematic is a symbolic drawing that shows how components in a circuit are connected and how the circuit functions. It does not show physical size, placement, or routing. A technician who can read schematics can trace power flow, understand control logic, locate test points, predict how a circuit behaves, and diagnose faults without guessing.

In PLC work, schematics appear in several forms:

- **Power circuit diagrams** showing supply, protection, contactors, and motors.
- **Control circuit diagrams** showing coils, contacts, pushbuttons, and safety devices.
- **PLC I/O wiring diagrams** showing how field devices connect to input and output terminals.
- **Terminal and cable (wiring) diagrams** showing physical terminals, wire numbers, and cable routing.
- **Panel layout drawings** showing where components are physically mounted.

**Key Points**

- A schematic shows **function**, a wiring diagram shows **physical connection**, and a layout drawing shows **location**.
- Symbols follow standards, but standards differ by region: **IEC 60617 / IEC 61346 / IEC 81346** (international and European), **NEMA / ANSI / IEEE 315** (North American), and **JIC** conventions (historic North American).
- Component **reference designations** (tags such as `K1`, `S2`, `M1`) tie symbols to physical parts and to parts lists.
- **Contacts are always drawn in their de-energized (shelf) state**, with the machine unpowered and no external force applied.
- Ladder-style control schematics read **left to right** and **top to bottom**, like a sentence.
- Always check the drawing legend and title block, since conventions vary between companies and regions.

---

### Types of Electrical Drawings

| Drawing Type | Purpose | Typical Content | Main Use |
| --- | --- | --- | --- |
| Single-line (one-line) diagram | High-level view of power distribution | One line represents a 3-phase circuit, with transformers, breakers, and buses | Understanding power flow and protection coordination |
| Schematic (elementary, ladder) diagram | Circuit function and logic | Rungs, contacts, coils, protection devices | Troubleshooting and design |
| Wiring (connection) diagram | Physical interconnections | Terminal numbers, wire colors, cable routes | Installation and wiring verification |
| Block diagram | System-level overview | Boxes and arrows for major functions | Architecture and communication |
| Panel layout | Physical arrangement | Component positions, dimensions, duct paths | Fabrication and maintenance access |
| P&ID (piping and instrumentation diagram) | Process equipment and instruments | Vessels, valves, instruments, control loops | Linking field instruments to PLC I/O |
| PLC I/O drawing | Connection of field devices to PLC modules | Module terminals, addresses, device tags | Commissioning and fault finding |
| Bill of materials (BOM) / parts list | Component identification | Tags, manufacturers, part numbers | Ordering and replacement |

```mermaid
flowchart TD
    A["Process or machine requirement"] --> B["Block diagram: system overview"]
    B --> C["Single-line diagram: power distribution"]
    C --> D["Schematic diagram: control and power circuit logic"]
    D --> E["PLC I/O drawing: field devices to modules"]
    D --> F["Wiring diagram: terminals and wires"]
    F --> G["Panel layout: physical mounting"]
    D --> H["Bill of materials"]
```

---

### Drawing Conventions and Standards

#### Common Symbol Standards

| Standard | Region / Use | Notes |
| --- | --- | --- |
| IEC 60617 | International | A database of graphical symbols, widely used in Europe and Asia |
| IEC 61346 / IEC 81346 | International | Reference designation rules for components and systems |
| IEC 61082 | International | Rules for preparing documents used in electrotechnology |
| IEC 60204-1 | International | Safety of machinery, electrical equipment of machines |
| IEEE / ANSI 315 | North America | Graphic symbols for electrical and electronics diagrams |
| NEMA ICS 19 | North America | Industrial control diagram symbols |
| NFPA 79 | North America | Electrical standard for industrial machinery |
| IEC 61131-3 | International | PLC programming languages (ladder diagram symbols follow a related convention) |

[Unverified] Exact standard numbers, editions, and the scope of each document change over time, so consult the current version and the company's drawing standard.

#### Standard Wire Colors and Labeling

Wire colors are specified by regional standards, and a particular site may follow its own rules.

| Purpose | Common IEC-style Practice | Common North American Practice |
| --- | --- | --- |
| Protective earth (PE) | Green/yellow | Green or green/yellow |
| AC power, line | Black (or brown, black, grey in 3-phase) | Black |
| Neutral | Blue | White |
| DC positive (+24 V) | Often red | Often blue |
| DC common (0 V) | Often blue | Often white with blue stripe |
| External voltage (from a separate source) | Orange | Yellow |

[Unverified] Color conventions vary between standards, countries, and employers, so confirm them against the specific machine documentation and applicable code before relying on color alone.

**Wire numbering.** Every wire is assigned a number (or an alphanumeric label) that stays the same on every drawing page and at both ends of the wire. Wires connected together at the same electrical point (an equipotential node) typically share one number. Wire numbers let a technician locate the same conductor in the schematic, the wiring diagram, and the physical panel.

---

### Fundamental Schematic Symbols

Symbols differ between the IEC and North American styles. The tables show the main differences at a conceptual level, and the exact graphics should be confirmed against the standard in use.

#### Power Sources and Conductors

| Element | Description | Notes |
| --- | --- | --- |
| Conductor (line) | A straight line | Represents a wire or trace |
| Junction (connection) | A dot where lines meet | A dot means connected |
| Crossing without a dot | Lines cross with no dot (or a small hop-over) | Not connected |
| Ground (earth) | Symbol of horizontal bars of decreasing length | Connection to earth |
| Chassis / frame | Hatched or angled lines | Connected to an enclosure, not necessarily earth |
| DC source | Longer line (positive) and shorter line (negative) | Battery or DC supply |
| AC source | A circle with a sine wave | AC supply |
| Fuse | A rectangle (IEC) or a curved element (North American) | Overcurrent protection |
| Transformer | Two coils with core lines | Voltage conversion and isolation |
| Terminal | A circle or small shape with a number | Connection point |
| Shield | Dashed outline around conductors | Cable screen |

**Important rule:** a **dot at a crossing** indicates a connection. Many older drawings use a bare crossing to mean no connection, but some drawings use a "bridge" or a hop. When a drawing uses a different rule, the legend should say so.

#### Passive and Semiconductor Components

| Component | Symbol Description |
| --- | --- |
| Resistor | A zigzag line (North American) or a rectangle (IEC) |
| Potentiometer | A resistor with an arrow wiper |
| Capacitor | Two parallel plates (polarized types add a + mark) |
| Inductor / coil | A series of loops, or a rectangle in IEC |
| Diode | A triangle pointing at a bar (current flows from anode to cathode) |
| Zener diode | A diode with bent ends on the bar |
| LED | A diode with two outward arrows |
| NPN transistor | A base line with an emitter arrow pointing outward |
| PNP transistor | A base line with an emitter arrow pointing inward |
| MOSFET | A gate line separated from a channel line |
| Optocoupler | An LED and a phototransistor inside one outline |
| Varistor (MOV) | A resistor with a diagonal line through it |

#### Switches and Contacts

| Device | Symbol Notes |
| --- | --- |
| Normally open (NO) contact | Open in the de-energized state, and closes when actuated |
| Normally closed (NC) contact | Closed in the de-energized state, and opens when actuated |
| Pushbutton (momentary) | A contact with an actuator arm, and a return spring is implied |
| Selector switch | A contact with positions marked |
| Limit switch | A contact with a roller or lever symbol |
| Pressure, temperature, level, flow switch | A contact with a symbol identifying the sensed variable |
| Emergency stop | A mushroom-head actuator on an NC contact with a latching feature |
| Circuit breaker | A contact with a trip mechanism indicator |
| Disconnect switch | A multi-pole switch drawn with a linked mechanism |

**The meaning of NO and NC.** "Normally" refers to the **shelf state**: the state with no power applied to a coil and no force applied to an actuator. It does not describe the usual state during machine operation.

**Example**

A pressure switch contact is labeled NO. When the tank is empty (no pressure), the contact is open. When the pressure rises above the setpoint, the contact closes. The drawing shows the contact open because the symbol represents the unpressurized state.

#### Coils, Relays, and Contactors

| Device | Description |
| --- | --- |
| Relay / contactor coil | A circle (North American) or a rectangle (IEC) with the tag, such as `K1` or `CR1` |
| Relay contact | Drawn separately from the coil, and shares the coil's tag |
| Time-delay relay coil | A coil with a timing symbol |
| On-delay contact (TON) | A contact with an arc or a semicircle showing which transition is delayed |
| Overload relay (thermal) | A heater element in the power circuit and an NC contact in the control circuit |
| Solenoid | A coil symbol with a valve or an actuator |
| Pilot lamp | A circle with an X or a letter (color indicator) |
| Horn / buzzer | A dedicated alarm symbol |

A **contactor coil and its contacts are drawn in different places** on the drawing. The tag (`K1`) is the thing that links them. Cross-references (see below) show where each of the contacts appears.

#### Motors and Loads

| Device | Symbol Description |
| --- | --- |
| Motor, 3-phase | A circle with M and 3~ |
| Motor, DC | A circle with M and a straight line |
| Servo motor | A motor symbol with an encoder symbol |
| Heater | A resistor symbol with a heater label |
| Transformer, control | Two coils with a core and voltage markings |
| Variable frequency drive | A rectangle with an input, an output, and a labeled VFD or a converter symbol |

#### PLC and Instrumentation Symbols

| Element | Representation |
| --- | --- |
| PLC CPU | A rectangle labeled with the controller model |
| Input module | A rectangle with terminal numbers and addresses (for example `%I0.0`, `I:1/0`) |
| Output module | A rectangle with terminal numbers and addresses (for example `%Q0.0`, `O:2/0`) |
| Proximity sensor (3-wire) | A rectangle with +V, 0 V, and signal, and often a PNP or NPN marker |
| Photoelectric sensor | A sensor box with an emitter/receiver symbol |
| Encoder | A box with A, B, Z, +V, 0 V |
| Analog transmitter (4–20 mA) | A circle with the measured variable letter and wiring (2-wire or 4-wire) |
| Thermocouple | Two dissimilar metal lines joined at a junction |
| RTD | A resistor symbol with a temperature arrow |
| Network connection | A thick line or a labeled port (Ethernet, PROFIBUS, Modbus) |

---

### Reference Designations (Component Tags)

Every device is given a unique code so that the schematic, the panel, and the parts list agree.

| Prefix | North American typical | IEC typical (IEC 81346 style) | Device |
| --- | --- | --- | --- |
| Relay | CR | K | Control relay |
| Contactor | M (motor starter), C | K, Q | Contactor |
| Pushbutton | PB | S | Pushbutton |
| Switch | SS, LS | S, B | Selector or limit switch |
| Fuse | F, FU | F | Fuse |
| Circuit breaker | CB | Q | Circuit breaker |
| Overload | OL | F | Overload relay |
| Timer | TR | K, KT | Time relay |
| Transformer | T, TX | T | Transformer |
| Motor | M | M | Motor |
| Sensor | PRX, PE | B | Sensor or transducer |
| Solenoid | SOL | Y | Valve / actuator |
| Lamp | PL | H | Pilot light or indicator |
| PLC | PLC | A | Programmable controller |
| Terminal | TB | X | Terminal block |

[Unverified] The prefix letters shown are common examples. The actual convention depends on the standard and on the company's drawing practice, so check the project's legend.

**Example**

A tag such as `-K1` (IEC) or `M1` (North American) refers to one specific contactor. The same tag appears on the coil, on each of its contacts, in the parts list, and on a label inside the panel.

---

### Ladder Schematics (Elementary Diagrams)

#### Structure

A ladder diagram is arranged like a ladder lying beside two vertical rails:

- **Left rail (L1, +24 V):** the supply, or "hot" side.
- **Right rail (L2, N, 0 V):** the return or common side.
- **Rungs:** horizontal lines between the rails, each containing input devices (contacts, switches) on the left and an output device (coil, lamp) on the right.

Power flows through a rung only if a **continuous path of closed contacts** exists from the left rail to the load on the right.

#### Reading Rules

1. Read from **left to right**, then from **top to bottom**.
2. Each rung is an independent logical statement.
3. **Contacts in series** form an **AND** condition.
4. **Contacts in parallel** form an **OR** condition.
5. The **coil** on the right energizes only when its rung has a continuous path.
6. Find every contact that shares a coil's tag, since they all change state together when the coil energizes.

The logical equivalent of a rung with contacts A, B in series and parallel branch C, driving coil Y, can be written as:

$$Y = (A \cdot B) + C$$

#### Cross-References

Large drawings use **cross-reference markers** to link a coil to its contacts on other pages. A typical marker (below the coil) lists the page and column or line number of every associated contact and shows whether each is NO or NC.

| Marker Example | Interpretation |
| --- | --- |
| `2.4` under a coil | One NO contact located on page 2, column 4 |
| `3.2 / 5.7` with an underlined number | An NC contact located on page 5, column 7, and an NO contact on page 3, column 2 |
| Dashed line from coil to contact | The graphical link between a coil and a mechanically operated contact |

[Unverified] Cross-reference formats differ between CAD systems and companies, so use the legend in the drawing set.

#### Example: Three-Wire Motor Start/Stop Circuit

The classic **three-wire control** circuit uses a stop button (NC), a start button (NO), and a **seal-in (holding) contact** from the contactor to keep the coil energized after the start button is released.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, sans-serif" font-size="13">
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Three-Wire Start/Stop Control Circuit (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="340" stroke="#333333" stroke-width="3" />
<line x1="580" y1="50" x2="580" y2="340" stroke="#333333" stroke-width="3" />
<text x="60" y="44" text-anchor="middle" font-weight="bold" fill="#333333">L1 (+24 V)</text>
<text x="580" y="44" text-anchor="middle" font-weight="bold" fill="#333333">L2 (0 V)</text>
<line x1="60" y1="130" x2="110" y2="130" stroke="#333333" stroke-width="2" />
<line x1="110" y1="130" x2="130" y2="130" stroke="#333333" stroke-width="2" />
<line x1="130" y1="115" x2="130" y2="145" stroke="#c62828" stroke-width="3" />
<line x1="150" y1="115" x2="150" y2="145" stroke="#c62828" stroke-width="3" />
<line x1="122" y1="150" x2="158" y2="110" stroke="#c62828" stroke-width="2" />
<line x1="150" y1="130" x2="260" y2="130" stroke="#333333" stroke-width="2" />
<text x="140" y="100" text-anchor="middle" fill="#c62828">S1 STOP</text>
<text x="140" y="172" text-anchor="middle" font-size="11" fill="#c62828">(NC)</text>
<line x1="260" y1="130" x2="290" y2="130" stroke="#333333" stroke-width="2" />
<line x1="290" y1="115" x2="290" y2="145" stroke="#2e7d32" stroke-width="3" />
<line x1="310" y1="115" x2="310" y2="145" stroke="#2e7d32" stroke-width="3" />
<line x1="310" y1="130" x2="440" y2="130" stroke="#333333" stroke-width="2" />
<text x="300" y="100" text-anchor="middle" fill="#2e7d32">S2 START</text>
<text x="300" y="172" text-anchor="middle" font-size="11" fill="#2e7d32">(NO)</text>
<line x1="260" y1="130" x2="260" y2="210" stroke="#333333" stroke-width="2" />
<line x1="260" y1="210" x2="290" y2="210" stroke="#333333" stroke-width="2" />
<line x1="290" y1="195" x2="290" y2="225" stroke="#1565c0" stroke-width="3" />
<line x1="310" y1="195" x2="310" y2="225" stroke="#1565c0" stroke-width="3" />
<line x1="310" y1="210" x2="360" y2="210" stroke="#333333" stroke-width="2" />
<line x1="360" y1="210" x2="360" y2="130" stroke="#333333" stroke-width="2" />
<text x="300" y="250" text-anchor="middle" fill="#1565c0">K1 seal-in (NO)</text>
<line x1="440" y1="130" x2="470" y2="130" stroke="#333333" stroke-width="2" />
<line x1="470" y1="115" x2="470" y2="145" stroke="#ef6c00" stroke-width="3" />
<line x1="490" y1="115" x2="490" y2="145" stroke="#ef6c00" stroke-width="3" />
<text x="480" y="100" text-anchor="middle" fill="#ef6c00">OL (NC)</text>
<line x1="490" y1="130" x2="520" y2="130" stroke="#333333" stroke-width="2" />
<circle cx="540" cy="130" r="20" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="540" y="135" text-anchor="middle" font-weight="bold" fill="#1565c0">K1</text>
<line x1="560" y1="130" x2="580" y2="130" stroke="#333333" stroke-width="2" />
<text x="320" y="330" text-anchor="middle" fill="#333333">Rung: L1 → S1 (NC) → [S2 (NO) OR K1 seal-in (NO)] → OL (NC) → K1 coil → L2</text>
</svg>

**How it works**

1. With all devices at rest (shelf state), the K1 coil is de-energized and the motor is off. S1 is closed, S2 is open, and the K1 seal-in contact is open.
2. Pressing **S2 (START)** closes a path through S1, S2, and the overload contact to the K1 coil.
3. K1 energizes, and its seal-in contact (in parallel with S2) closes, providing a second path.
4. When S2 is released, the seal-in contact holds the coil energized.
5. Pressing **S1 (STOP)** opens the NC contact, breaks both paths, and drops out K1. The seal-in opens, and releasing S1 does not restart the motor.
6. If the thermal overload trips, its NC contact opens and the coil drops out in the same way.

The logical equation is:

$$K1 = \overline{S1} \cdot (S2 + K1) \cdot \overline{OL}$$

This is a **latching (memory) circuit**. A loss of power causes the motor to stop, and it does not restart automatically when power returns, which is a safety-relevant property for equipment that must not start unexpectedly. [Inference] Whether a specific installation meets its required restart-prevention rules depends on the applicable machinery standard and the risk assessment.

#### Power Circuit for the Same Motor

The control circuit above energizes the contactor coil. The **power circuit** carries motor current:

| Element | Role |
| --- | --- |
| Disconnect or main breaker | Isolates the circuit and provides short-circuit protection |
| Fuses or motor-protection circuit breaker | Short-circuit and overcurrent protection |
| Contactor power contacts (K1, three poles) | Switch the 3-phase supply to the motor |
| Overload relay heaters (OL) | Sense motor current, and trip the OL control contact on sustained overload |
| Motor (M1) | The load |

The overload relay appears in two places on the drawing, the **heater elements** in the power circuit and the **auxiliary NC contact** in the control circuit. Both share the tag `OL`.

```mermaid
flowchart LR
    A["3-phase supply L1, L2, L3"] --> B["Disconnect or breaker"]
    B --> C["Short-circuit protection"]
    C --> D["Contactor K1 power poles"]
    D --> E["Overload relay OL heaters"]
    E --> F["Motor M1"]
    G["Control transformer"] --> H["Control fuse"]
    H --> I["Stop S1 NC"]
    I --> J["Start S2 NO with K1 seal-in"]
    J --> K["OL NC contact"]
    K --> L["K1 coil"]
    L -. "closes" .-> D
    OL2["OL heaters sense current"] -.-> K
```

---

### Reading a Schematic: A Systematic Procedure

1. **Check the title block.** Read the project name, drawing number, revision, date, and author. Confirm that this is the current revision.
2. **Find the legend and notes.** Look for symbol definitions, abbreviations, voltage levels, and special rules.
3. **Identify the power sources.** Locate the main supply, the control transformer, and the 24 V DC supply, and note voltage levels.
4. **Identify the protective devices.** Find fuses, breakers, and overloads.
5. **Locate the load.** Start with the output (the motor, valve, or lamp) and ask what conditions energize it.
6. **Trace backward from the output.** Follow the rung to the left, listing every contact in series and every parallel branch.
7. **Determine the shelf state of every contact.** Then work out which contacts must change for the output to energize.
8. **Use cross-references** to find other contacts of the same coil and other rungs that depend on it.
9. **Verify against the physical equipment.** Match tags, wire numbers, and terminal numbers with the labels on the panel.
10. **Mark up a copy** during troubleshooting, and record the findings so that drawings can be corrected after repairs.

**Example**

A motor will not start. The schematic shows the K1 coil rung with S1 (NC), S2 (NO), and OL (NC) in series. At the K1 coil terminals the technician measures 0 V while pressing S2, with 24 V present at L1.

**Output**

Working left to right along the wire numbers, the technician measures at each device. A voltage at the S1 input terminal and none at its output terminal places the fault at S1 or its wiring, such as an open stop button or a loose terminal. The schematic tells exactly which terminals to test, and this avoids testing every component in the panel.

---

### Wire Numbering, Terminals, and Cross-Referencing to the Panel

#### Terminal Blocks

Terminal strips are labeled `X1`, `X2`, or `TB1`, and each terminal has a number. A wire label such as `101` identifies the conductor, and `X1:5` identifies terminal 5 on strip X1. When a wire is spliced through a terminal, both sides normally carry the same wire number.

#### Device Terminal Markings

Standard terminal numbers on contactors and relays help identify the function of each terminal without a drawing.

| Marking (IEC style) | Meaning |
| --- | --- |
| A1, A2 | Coil terminals |
| 1/L1, 3/L2, 5/L3 | Power input terminals |
| 2/T1, 4/T2, 6/T3 | Power output terminals |
| 13–14 | Normally open auxiliary contact (the first digit is the position, and the digits ending in 3 and 4 mean NO) |
| 21–22 | Normally closed auxiliary contact (the digits ending in 1 and 2 mean NC) |
| 95–96 | Overload NC contact |
| 97–98 | Overload NO contact |

For a typical IEC auxiliary contact marked `13–14`, the digit **1** is the contact position within the device, and the digits **3 and 4** indicate NO. For `21–22`, the digit **2** is the position and **1 and 2** indicate NC. These are widely used conventions and apply to devices that follow the IEC marking scheme.

---

### PLC I/O Wiring Diagrams

A PLC I/O drawing connects the controller's input and output points to field devices. Each connection typically shows:

- **Module and terminal number** (for example, `DI Module 2, terminal 3`).
- **Address** (for example, `%I0.3` or `I:2/3`).
- **Tag name** (for example, `START_PB` or `PRESSURE_SW_1`).
- **Device description and location.**
- **Wire number and cable number.**
- **Power source and common** for the module group.

#### Sinking and Sourcing in Drawings

Sensor type and input module type must match. Drawings show the type with an abbreviation or symbol.

| Sensor Type | Behavior | Required Input Type |
| --- | --- | --- |
| PNP (sourcing) | Switches +V to the signal wire when active | Current-sinking input (common IEC 61131-2 style) |
| NPN (sinking) | Switches 0 V to the signal wire when active | Current-sourcing input |
| Dry contact (mechanical switch) | Passes the module's supplied voltage when closed | Either, depending on how the common is wired |

#### Example: Digital Input Wiring

```plaintext
24 V DC supply (+) ----+---------------------+
|                     |
                  [S2 START]            [Sensor +V]
|                     |
                       +--> Input I0.0       +--> Sensor signal --> Input I0.1
|
24 V DC supply (0 V) --+-- Input COM --------+-- Sensor 0 V
```

This sketch shows a push button and a 3-wire PNP sensor wired to a current-sinking input module, with the supply common connected to the module's common terminal. The wiring pattern differs between manufacturers and module types, so confirm it in the module's installation manual.

#### Example: Output Wiring

A solenoid valve is driven by a transistor output.

```plaintext
24 V DC (+) ----> Output module supply (+)
|
Output Q0.0 --> [Solenoid coil Y1] --> 0 V   (sourcing output)
```

For an inductive load such as a solenoid, the drawing should show a **flyback diode** across the coil, or a note stating that the module provides internal suppression.

#### Linking the I/O Drawing to the Program

The addresses on the I/O drawing must agree with the PLC program.

```iecst
(* Map physical I/O to named variables, matching the I/O drawing *)
VAR
    StartPB   AT %I0.0 : BOOL;   (* S2 start, NO,  X1:3 *)
    StopPB    AT %I0.1 : BOOL;   (* S1 stop,  NC,  X1:4 *)
    Overload  AT %I0.2 : BOOL;   (* OL contact, NC, X1:5 *)
    MotorK1   AT %Q0.0 : BOOL;   (* K1 coil,       X2:1 *)
END_VAR

(* Stop and overload are wired NC, so TRUE means healthy *)
MotorK1 := (StartPB OR MotorK1) AND StopPB AND Overload;
```

Notice that wiring the stop button and overload as **NC contacts** means the input is TRUE when the circuit is healthy. A broken wire makes the input FALSE and stops the motor, which is a **fail-safe** design. Wiring a stop button as NO would leave the motor running after a wire break and nobody would know. [Inference] This is a widely used best practice, and the applicable machine-safety standard determines whether it is sufficient for a specific machine.

---

### Safety Circuits on Schematics

Safety functions often have dedicated drawing conventions.

- **Emergency stop (E-stop)** contacts are NC and drawn with a mushroom actuator and a latching indicator.
- **Dual-channel** safety circuits show two independent contacts, so a single fault does not remove the stop function.
- **Safety relays and safety PLCs** appear as labeled modules with channel outputs.
- **Guard door interlocks** appear with the door in its **closed** state in some conventions, and the NO/NC meaning depends on the interlock type. Always confirm with the legend.
- A **performance level (PL)** or **safety integrity level (SIL)** note may appear on the drawing for the safety function.

Safety circuits must not be altered or bypassed without authorization and a documented risk assessment.

---

### Common Conventions and Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Misreading the shelf state of contacts | Wrong conclusions about which contacts must change | Remember that every contact is drawn de-energized |
| Treating a contact tag as a coil | Confusion about which device actually operates | Check the symbol: a coil is a circle or rectangle, and a contact is two bars or a switch |
| Ignoring cross-references | Missing the other contacts of a relay | Follow cross-reference markers to every page |
| Assuming a crossing means a connection | A fault diagnosis that includes a non-existent connection | Look for the junction dot, and check the legend |
| Mixing IEC and North American symbols | Misreading a device | Identify the symbol standard on the legend sheet |
| Using an outdated revision | Working from drawings that no longer match the machine | Check the revision block and the "as-built" status |
| Overlooking power-circuit and control-circuit separation | Wrong voltage assumptions | Note the voltage of each section, and find the control transformer |
| Trusting a drawing that does not match reality | Wasted time and unsafe assumptions | Verify against the panel, and update the drawings |

---

### Practice Examples

#### Example 1: Identify the Circuit

A rung reads: L1 → pressure switch PS1 (NO) → [timer contact TR1 (NO) in parallel with pushbutton PB3 (NO)] → solenoid SOL1 → L2.

**Output**

- SOL1 energizes when PS1 is closed **and** either TR1 is closed or PB3 is pressed.
- Logical equation: $SOL1 = PS1 \cdot (TR1 + PB3)$
- With the machine at rest (low pressure, timer not timed out, button released), the SOL1 rung is open.

#### Example 2: Trace a Fault

The K1 contactor does not pull in. Measurements show 24 V at the left side of S1, 24 V at the right side of S1, and 0 V at the right side of the OL contact.

**Output**

- Voltage passes through S1 and the START circuit (assuming S2 is pressed or K1 is sealed in), and is lost somewhere between S2/seal-in and the OL output.
- The probable cause is an open overload contact (a tripped overload), or a loose terminal in that section of the rung.
- Resetting the overload and checking the load for the reason it tripped is the next step.

#### Example 3: Read a Power Circuit

A three-phase motor is shown with a disconnect, fuses, contactor K1, overload OL, and motor M1.

**Output**

- Supply path: L1, L2, L3 → disconnect → fuses → K1 power contacts (open at rest) → OL heaters → M1.
- With K1 de-energized, no voltage reaches the motor terminals. Voltage is present at the load side of the disconnect and at the line side of K1 when the disconnect is closed.
- This tells the technician where to test for incoming power safely, using the appropriate PPE and lock-out procedures.

---

### Good Practice

1. **Obtain current drawings** and confirm the revision before starting work.
2. **Read the legend first.** It resolves most doubts about symbols and conventions.
3. **Think in the shelf state.** For every contact, ask whether the symbol shows it open or closed with the machine off.
4. **Use the schematic to plan the test.** Choose test points before touching anything.
5. **Mark changes in red** (redline) during repairs and update the master drawings afterward.
6. **Never rely on color alone** for wire identification. Use the wire number.
7. **Respect safety circuits.** Do not bypass E-stops, guards, or interlocks.
8. **De-energize and verify** before working inside a panel, following the site lock-out/tag-out procedure.
9. **Keep drawings accessible** in the panel, with a protected copy for field use.

---

**Conclusion**

Electrical schematics are the common language of control engineering. A reader who understands symbols, reference designations, ladder structure, cross-references, shelf-state contact logic, and the relationship between power and control circuits can trace any rung, predict circuit behavior, and locate faults quickly. In a PLC environment, the same skills extend to I/O wiring diagrams, where physical terminals, sensor types, and program addresses must all agree. Consistent reading discipline, with a check of the legend, the revision, and the shelf state, prevents most misinterpretations.

**Related Topics**

- Ladder logic programming and its relationship to relay schematics
- Motor control circuits: reversing, star-delta, and soft starters
- Sinking and sourcing I/O wiring for NPN and PNP sensors
- Safety circuit design with E-stops, safety relays, and dual-channel monitoring
- P&ID reading and instrument tag conventions (ISA 5.1)
- Wire sizing, overcurrent protection, and short-circuit current ratings
- Grounding, shielding, and cable routing in control panels
- Electrical CAD tools and drawing management
- As-built documentation and drawing revision control
- Multimeter troubleshooting techniques guided by schematics