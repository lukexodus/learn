## Line Diagrams and Ladder Wiring Schematics


A **line diagram** (also called a **ladder diagram**, **elementary diagram**, or **schematic diagram**) is a symbolic drawing that shows the electrical operation of a control circuit. It arranges devices between two vertical **power rails** (the "sides" of the ladder) with horizontal **rungs** (the "steps") that each contain input devices (contacts, switches, pushbuttons) and an output device (a coil, lamp, or solenoid). A **ladder wiring schematic** extends the line diagram with wire numbers, terminal designations, cross-references, and device tags so that the drawing can be used to build, test, and troubleshoot a real panel. A **wiring diagram** (connection diagram) is a different document: it shows the physical location of devices and the actual routing of conductors. The line diagram shows *how the circuit works*, while the wiring diagram shows *how it is connected*. Ladder logic in PLC programming descends directly from this drawing convention, which is why the two share the same appearance and reading rules.

---

### 1. Types of Electrical Control Drawings

| Drawing Type | Purpose | Shows | Does Not Show |
| --- | --- | --- | --- |
| **Line (ladder) diagram** | Explain circuit operation and logic | Devices in logical order between two rails | Physical location, actual wire paths |
| **Schematic with wire numbers** | Build and troubleshoot | Line diagram plus wire numbers, terminal numbers, cross-references | Device location in the panel |
| **Wiring (connection) diagram** | Point-to-point assembly | Terminals, wire routing, device layout | Logical operation |
| **Power (one-line) diagram** | Show the power distribution path | Source, protective devices, starters, motors | Control logic detail |
| **Panel layout drawing** | Mechanical arrangement | Device positions, dimensions, duct paths | Electrical connections |
| **Terminal (interconnection) diagram** | Field wiring | Terminal strips, cables, field devices | Internal panel logic |
| **I/O list and PLC wiring diagram** | Document PLC connections | Module, channel, address, field device, wire number | Control logic |
| **Bill of materials (BOM)** | Procurement and maintenance | Part numbers, ratings, quantities | Connections |

```mermaid
flowchart LR
    REQ[Control Requirements] --> LINE[Line / Ladder Diagram]
    LINE --> SCH[Schematic with Wire Numbers and Cross-References]
    SCH --> LAY[Panel Layout]
    SCH --> WIR[Wiring / Connection Diagram]
    SCH --> IO[I/O List and PLC Wiring Diagram]
    SCH --> BOM[Bill of Materials]
    LAY --> BUILD[Panel Build]
    WIR --> BUILD
    IO --> BUILD
    BUILD --> TEST[Test and Commissioning]
    TEST --> ASB[As-Built Documentation]
```

**Key Points**

- The line diagram is the master logic document. Other drawings are derived from it and must stay consistent with it.
- A control circuit is normally drawn separately from the power circuit, which is drawn as a one-line or three-line diagram.
- Revision control matters: the as-built drawing set must match the machine.

---

### 2. Structure of a Line Diagram

#### 2.1 Rails and Rungs

| Element | Description |
| --- | --- |
| **Left rail (L1, +24 V, or "hot")** | The vertical line carrying the supply (control power) side |
| **Right rail (L2, N, 0 V, or "neutral/common")** | The vertical line carrying the return side |
| **Rung** | A horizontal path between the rails. Each rung typically contains one output (coil, lamp) and the conditions that control it |
| **Branch** | A parallel path within a rung (an OR function) |
| **Contact (input) area** | Left of the output. Switches and relay contacts that form the control conditions |
| **Output (load) area** | Right of the contacts. Coils, lamps, solenoids, and horns |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, sans-serif" font-size="12">
<title>Anatomy of a Line (Ladder) Diagram (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Anatomy of a Line (Ladder) Diagram (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="60" y1="50" x2="60" y2="390" stroke-width="3" />
<line x1="720" y1="50" x2="720" y2="390" stroke-width="3" />
<line x1="60" y1="100" x2="130" y2="100" />
<line x1="130" y1="86" x2="130" y2="114" />
<line x1="150" y1="86" x2="150" y2="114" />
<line x1="124" y1="112" x2="156" y2="88" />
<line x1="150" y1="100" x2="250" y2="100" />
<line x1="250" y1="86" x2="250" y2="114" />
<line x1="270" y1="86" x2="270" y2="114" />
<line x1="270" y1="100" x2="400" y2="100" />
<line x1="400" y1="86" x2="400" y2="114" />
<line x1="420" y1="86" x2="420" y2="114" />
<line x1="414" y1="112" x2="446" y2="88" />
<line x1="420" y1="100" x2="640" y2="100" />
<circle cx="660" cy="100" r="20" />
<line x1="680" y1="100" x2="720" y2="100" />
<line x1="200" y1="100" x2="200" y2="160" />
<line x1="200" y1="160" x2="250" y2="160" />
<line x1="250" y1="146" x2="250" y2="174" />
<line x1="270" y1="146" x2="270" y2="174" />
<line x1="270" y1="160" x2="330" y2="160" />
<line x1="330" y1="160" x2="330" y2="100" />
<line x1="60" y1="270" x2="250" y2="270" />
<line x1="250" y1="256" x2="250" y2="284" />
<line x1="270" y1="256" x2="270" y2="284" />
<line x1="270" y1="270" x2="640" y2="270" />
<circle cx="660" cy="270" r="18" />
<line x1="647" y1="257" x2="673" y2="283" />
<line x1="673" y1="257" x2="647" y2="283" />
<line x1="678" y1="270" x2="720" y2="270" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="60" y="42">L1 / +24 V (left rail)</text>
<text x="720" y="42">L2 / 0 V (right rail)</text>
<text x="140" y="76">STOP (NC)</text>
<text x="260" y="76">START (NO)</text>
<text x="410" y="76">OL (NC)</text>
<text x="660" y="104" font-weight="bold">M</text>
<text x="660" y="138">Output: coil</text>
<text x="260" y="196">Branch: seal-in contact M (NO)</text>
<text x="20" y="104" font-size="11">Rung 1</text>
<text x="260" y="248">M aux (NO)</text>
<text x="660" y="304">RUN lamp</text>
<text x="20" y="274" font-size="11">Rung 2</text>
<text x="390" y="360">Read left to right, top to bottom. A rung is TRUE when a closed path exists from rail to rail.</text>
<text x="390" y="380">Contacts are on the left and the output device is on the right.</text>
</g>
</svg>

#### 2.2 Drawing Conventions

| Convention | Rule |
| --- | --- |
| **Reading order** | Left to right within a rung, top to bottom down the page |
| **Rung independence** | Each rung is read as its own circuit between the rails |
| **Output position** | Coils, lamps, and loads sit at the right side next to the right rail |
| **One load per rung** | Each rung contains one load. Two loads in series are avoided because the voltage divides between them |
| **Loads in parallel** | Where two loads are needed at the same time, they are placed on separate rungs or in parallel branches |
| **Contacts at coil side** | All switching devices are placed on the ungrounded (hot) side and coils at the grounded (neutral) side, so a ground fault cannot energize a coil unintentionally |
| **Normal state** | Devices are drawn in the **de-energized, unactuated** state (shelf state) |
| **Orientation** | Contacts are drawn vertically or horizontally depending on the standard. NFPA/ANSI drawings favor horizontal rungs |
| **Spacing** | Rungs are evenly spaced with a rung or line number in the margin |

**Key Points**

- Every device is shown at rest. A pushbutton or relay is drawn in the state it has with no power and no one touching it.
- A coil and **all** of its contacts keep the **same tag** (for example K1, M1, CR2) wherever they appear in the drawing.
- Place switches before the coil, and tie the coil to the grounded rail. This is the standard safe practice described in NFPA 79 and IEC 60204-1.

---

### 3. Standards and Symbol Sets

Three symbol conventions are common. Many drawings use one set consistently, and a legend page is included.

| Standard | Region / Use | Notes |
| --- | --- | --- |
| **ANSI / IEEE 315, NEMA ICS 19 (JIC symbols)** | North America | Contacts drawn as parallel lines (NO) or parallel lines with a diagonal slash (NC). Coils drawn as circles |
| **IEC 60617 / IEC 61082** | International | Contacts drawn as a gap with an angled blade. Coils drawn as rectangles |
| **ISO 1219** | Fluid power | Hydraulic and pneumatic symbols, used on electro-pneumatic schematics |
| **IEC 81346 / IEC 61346** | Reference designations | Structure and naming of equipment IDs |
| **NFPA 79 / IEC 60204-1** | Machine electrical | Drawing, marking, and documentation requirements for machines |
| **IEC 61082-1** | Documentation | Preparation of diagrams, tables, and charts |
| **IEEE 91** | Logic symbols | Logic function symbols |

#### 3.1 Common Symbols

| Device | ANSI/NEMA Style | IEC Style |
| --- | --- | --- |
| **Normally open contact (NO)** | Two parallel short lines `| |` | A break with an angled blade |
| **Normally closed contact (NC)** | Two parallel short lines with a diagonal slash `|/|` | A blade resting on the contact, drawn with a bar |
| **Coil (relay, contactor, solenoid)** | Circle containing the tag | Rectangle (A1/A2 terminals) |
| **Pushbutton NO** | Contact with an operator symbol above it | Contact with an actuator symbol |
| **Pushbutton NC** | NC contact with an operator symbol | NC contact with an actuator symbol |
| **Selector switch** | Contact with a position chart | Contact with a position chart |
| **Pilot light** | Circle with a letter for the color (R, G, A, B, W) | Circle with a cross |
| **Overload relay contact** | NC contact marked OL | NC contact marked with a thermal symbol |
| **Limit switch NO / NC** | Contact with a lever symbol | Contact with a roller or lever symbol |
| **Timer contact (on-delay NO)** | Contact with an arrow or a delayed-closing mark | Contact with a delay symbol |
| **Fuse** | Rectangle with a line through it | Rectangle |
| **Motor (3-phase)** | Circle containing M | Circle containing M 3~ |
| **Ground (earth)** | Three decreasing horizontal lines | Same |

Always include a **symbol legend** on the drawing set. Manufacturers' packages may use small variants.

---

### 4. Device Identification and Naming

#### 4.1 Reference Designations (Device Tags)

Each device has a unique **tag**. Letter codes come from standards such as IEC 81346 and ANSI/IEEE 315 (and company standards).

| Device | IEC Letter Code | Common North American Tag |
| --- | --- | --- |
| **Contactor** | K or KM | M, C |
| **Control relay** | K or KA | CR |
| **Timer relay** | K or KT | TR, TD |
| **Overload relay** | F | OL |
| **Fuse / circuit protector** | F or Q | FU, CB |
| **Disconnect switch** | Q | DS |
| **Motor** | M | MTR, M |
| **Transformer** | T | T, CPT |
| **Pushbutton** | S | PB, LS |
| **Pilot light** | H | PL |
| **Limit switch** | B or S | LS |
| **Sensor (proximity, photoelectric)** | B | PX, PE |
| **Solenoid valve coil** | Y | SOL, SV |
| **Power supply (24 VDC)** | G or T | PS |
| **PLC** | A | PLC |
| **Terminal block** | X | TB |

#### 4.2 Naming Practice

- Use a **consistent**, sequential tag scheme (for example `K1`, `K2`, `KT1`, `S1`, `H1`).
- Where multiple machines or panels share a drawing set, add a **prefix** for location or function (for example `=M1+CP-K1` in IEC 81346 style, or `M1-K1` for machine 1).
- The tag on the schematic must match the **physical label** on the device and the entry in the **bill of materials**.
- Terminal tags for coils are **A1/A2**. Contact terminals follow the IEC numbering (for example 13-14 for NO, 21-22 for NC, with the contact set position as the first digit).

---

### 5. Wire Numbering and Terminal Marking

#### 5.1 Wire Numbering Principles

Each distinct electrical point (a **node**) receives a **unique wire number**. All wires that remain at the same electrical potential (connected together with no device between them) share the **same** number.

| Rule | Description |
| --- | --- |
| **Same node, same number** | Wires joined at a terminal block or splice carry the identical number |
| **Different node, different number** | A wire number changes when it passes through a device (contact, coil, resistor, fuse) |
| **Sequential numbering** | Numbers run in order from the left rail across the rung |
| **Rung-based numbering** | Common approach: the rung number forms part of the wire number (for example wires in rung 7 are 701, 702, 703) |
| **AC vs DC distinction** | Use different prefixes or colors for AC control, DC control, and power circuits |
| **Consistent markers** | Marker sleeves match the schematic on both ends of the wire |

**Example (rung-based numbering):**

| Wire | Between | Reason |
| --- | --- | --- |
| 101 | Left rail (after fuse) and the STOP contact | Same node as the rail |
| 102 | STOP contact and the START contact / seal-in contact | New node after the STOP device |
| 103 | START / seal-in contact and the OL contact | New node after START |
| 104 | OL contact and the coil K1 (A1) | New node after the OL contact |
| 100 or 0 | Coil K1 (A2) and the right rail | The grounded (neutral) conductor |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, sans-serif" font-size="12">
<title>Start/Stop Rung with Wire Numbers (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Start/Stop Rung with Wire Numbers (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="60" y1="50" x2="60" y2="260" stroke-width="3" />
<line x1="720" y1="50" x2="720" y2="260" stroke-width="3" />
<line x1="60" y1="110" x2="140" y2="110" />
<line x1="140" y1="96" x2="140" y2="124" />
<line x1="160" y1="96" x2="160" y2="124" />
<line x1="134" y1="122" x2="166" y2="98" />
<line x1="160" y1="110" x2="260" y2="110" />
<line x1="260" y1="96" x2="260" y2="124" />
<line x1="280" y1="96" x2="280" y2="124" />
<line x1="280" y1="110" x2="400" y2="110" />
<line x1="210" y1="110" x2="210" y2="170" />
<line x1="210" y1="170" x2="260" y2="170" />
<line x1="260" y1="156" x2="260" y2="184" />
<line x1="280" y1="156" x2="280" y2="184" />
<line x1="280" y1="170" x2="340" y2="170" />
<line x1="340" y1="170" x2="340" y2="110" />
<line x1="400" y1="96" x2="400" y2="124" />
<line x1="420" y1="96" x2="420" y2="124" />
<line x1="394" y1="122" x2="426" y2="98" />
<line x1="420" y1="110" x2="620" y2="110" />
<circle cx="640" cy="110" r="20" />
<line x1="660" y1="110" x2="720" y2="110" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="60" y="42">L1 (X1 fused)</text>
<text x="720" y="42">N (X2)</text>
<text x="150" y="86">S1 STOP</text>
<text x="270" y="86">S2 START</text>
<text x="410" y="86">F1 OL 95-96</text>
<text x="640" y="114" font-weight="bold">K1</text>
<text x="640" y="148">A1 / A2</text>
<text x="270" y="204">K1 13-14 (seal-in)</text>
<text x="100" y="130" fill="currentColor">101</text>
<text x="215" y="130" fill="currentColor">102</text>
<text x="340" y="130" fill="currentColor">103</text>
<text x="520" y="130" fill="currentColor">104</text>
<text x="690" y="130" fill="currentColor">100</text>
<text x="390" y="250">Wire 102 joins the STOP output, the START input, and the seal-in input (same node).</text>
<text x="390" y="270">Wire 103 joins the START output, the seal-in output, and the OL input (same node).</text>
</g>
</svg>

#### 5.2 Terminal Block Identification

| Item | Practice |
| --- | --- |
| **Terminal strip tag** | A unique ID such as `TB1`, `X1`, or `-X10` |
| **Terminal number** | Each point numbered in sequence (`TB1-1`, `TB1-2`) |
| **Field wiring terminals** | Often grouped on separate strips, labeled and segregated by voltage |
| **Spare terminals** | Reserved for expansion and noted on the drawing |
| **Jumpers and links** | Shown on the drawing so the as-built condition is clear |

#### 5.3 Wire Color Coding (Typical Practice)

Color rules come from standards such as NFPA 79 and IEC 60204-1 and can be changed by the user specification. Verify the current edition.

| Circuit | Typical Color |
| --- | --- |
| AC power, ungrounded (line) conductors | Black |
| AC control, ungrounded | Red |
| DC control, ungrounded | Blue |
| Grounded conductor (AC neutral or DC common) | White, or white with a stripe (blue with white for DC in some standards) |
| Equipment grounding conductor | Green or green with yellow stripe |
| Foreign voltage (from an external source, left energized when the main is off) | Yellow or orange |

**Key Points**

- Put the **wire number on the drawing and on the wire sleeve** at both ends. A wire without a number cannot be traced from the drawing.
- Foreign (external) voltage circuits should be distinct in color and flagged in the documentation, because they stay energized when the main disconnect is open.

---

### 6. Cross-Referencing

A **cross-reference** system links each coil to the location of its contacts so a reader can find every use of a device without searching the whole drawing set.

#### 6.1 Rung (Line) Number Cross-Reference

A small number appears beside each coil showing the rungs where its contacts are used. Contacts show the rung where their coil sits. Normally closed contacts are often marked with an underline or a bar.

```text
 Rung 1:  | STOP     START     OL                           K1 (coil)  |  Cross-ref: 1, 2, 4, 7(NC)
|---]/[----] [---+---]/[----------------------------( K1 )---|
|        K1      |
|        ] [-----+
 Rung 2:  | K1                                               RUN LAMP   |
|---] [------------------------------------------( H1 )----|
```

In the example, the coil K1 on rung 1 carries a note such as "2, 4, 7̲", meaning contacts appear on rungs 2 and 4 (NO) and rung 7 (NC, underlined).

#### 6.2 Contact Location Tables

Larger drawings place a table under each coil:

| Coil | NO Contacts (rungs / sheets) | NC Contacts (rungs / sheets) | Unused |
| --- | --- | --- | --- |
| K1 | 2, 4, 12 | 7 | 1 NO |
| K2 | 3, 5 | 8, 9 | None |
| KT1 | 6 | None | 1 NC |

Listing unused contacts makes maintenance and modification easier.

#### 6.3 Sheet and Zone Cross-Reference

On multi-page drawing sets, references take the form **sheet / column / row** (for example `12.C4`) or **sheet.rung** (for example `3.15`). Wires that continue between sheets use **off-page connectors** labeled with the destination sheet and wire number.

**Key Points**

- Every contact **must** be traceable back to its coil. A contact tag without a coil, or a coil with unused or missing contact references, signals a drawing error.
- Updating one drawing without updating the cross-reference is a frequent cause of commissioning errors.

---

### 7. Reading a Line Diagram

#### 7.1 Step-by-Step Method

| Step | Action |
| --- | --- |
| 1 | Identify the **control voltage** and the rails (L1/L2 or +24 V/0 V) |
| 2 | Locate the **power source** (transformer, fuses, supply) feeding the rails |
| 3 | Read the **legend** and **tag list** to understand the symbols and device names |
| 4 | Pick a single **rung** and find its output (coil, lamp, solenoid) |
| 5 | Trace the **conditions** to the left. Series devices form AND logic, parallel branches form OR logic |
| 6 | Use the **cross-reference** to find where the coil's contacts are used in other rungs |
| 7 | Determine the **shelf (rest) state** of every device and decide which must change for the rung to energize |
| 8 | Follow the **sequence of operation** by simulating one operator action at a time |
| 9 | Check **interlocks, overloads, and safety devices** and note which of them can stop the rung |
| 10 | Confirm the result against the **written sequence of operation** |

#### 7.2 Logic Interpretation

| Arrangement in the Rung | Logical Function |
| --- | --- |
| NO contacts in series | AND |
| NO contacts in parallel | OR |
| NC contact | NOT |
| NC contacts in series | NOR |
| NC contacts in parallel | NAND |
| NO contact in parallel with a start contact, using the coil's own contact | Seal-in (latch/memory) |
| NC contact of another coil in series with a coil | Interlock (mutual exclusion) |

#### 7.3 Worked Example: Reading a Reversing Starter Control Circuit

Rungs (reduced to the control portion):

```mermaid
flowchart LR
    L1["L1 (fused)"] --> STOP["STOP (NC)"]
    STOP --> NODE{{"Node 102"}}
    NODE --> FWD["FWD PB (NO) + KF 13-14 seal-in"]
    FWD --> KRNC["KR 21-22 (NC) interlock"]
    KRNC --> OL1["OL 95-96 (NC)"]
    OL1 --> KFC["KF coil"]
    NODE --> REV["REV PB (NO) + KR 13-14 seal-in"]
    REV --> KFNC["KF 21-22 (NC) interlock"]
    KFNC --> OL2["OL 95-96 (NC)"]
    OL2 --> KRC["KR coil"]
    KFC --> N["N / 0 V"]
    KRC --> N
```

**Reading procedure:**

1. Both coil rungs share the STOP contact (series element) and the overload contact. Either one opening stops both directions.
2. Rung KF: the FWD pushbutton and the KF seal-in form a parallel (OR) branch. In series with it, the KR NC contact blocks the rung whenever KR is energized (electrical interlock).
3. Rung KR mirrors rung KF with the roles reversed.
4. If KF is energized, its NC contact in the KR rung is open, so pressing REV does nothing until STOP is pressed (a **stop-before-reverse** scheme).

#### 7.4 Sequence of Operation Table

Documenting each state in a table reduces misreading.

| State | STOP | FWD | REV | KF | KR | Motor |
| --- | --- | --- | --- | --- | --- | --- |
| Idle | Closed | Open | Open | Off | Off | Stopped |
| FWD pressed | Closed | Closed | Open | On | Off | Forward |
| FWD released (sealed) | Closed | Open | Open | On | Off | Forward |
| REV pressed while forward | Closed | Open | Closed | On | Off (blocked by KF NC) | Forward |
| STOP pressed | Open | Open | Open | Off | Off | Stopped |
| REV pressed after stop | Closed | Open | Closed | Off | On | Reverse |

---

### 8. Drawing Control Circuits Step by Step

#### 8.1 Design Procedure

| Step | Action |
| --- | --- |
| 1 | Write a **sequence of operation** in plain language (start conditions, stop conditions, interlocks, alarms) |
| 2 | List all **inputs** (pushbuttons, selectors, sensors, overloads, safety devices) and **outputs** (coils, lamps, solenoids) |
| 3 | Draw the **rails**, the **control power source**, and the **protective devices** (CPT, fuses) |
| 4 | Draw one rung per output. Add the series and parallel contacts that control it |
| 5 | Add **seal-ins**, **interlocks**, and **permissives** |
| 6 | Place **stop and safety devices (NC)** in series so any one opening stops the circuit |
| 7 | Assign **device tags** and keep coil and contact tags identical |
| 8 | Add **wire numbers**, terminal numbers, and **cross-references** |
| 9 | Review against the sequence of operation. Simulate by hand or in software |
| 10 | Create the **panel layout**, **wiring diagram**, **I/O list**, and **BOM** from the schematic |
| 11 | Peer-review, issue with a revision, and manage changes |

#### 8.2 Layout Practices

- Arrange rungs so that the circuit follows the **natural order of operation**: permissives and safety circuits first, then start/stop, then outputs, then indicators.
- Place **emergency stop, safety gate, and overload** circuits at the top or in a clearly labeled zone.
- Keep related rungs together, grouped by machine or function, with **section headings** (for example "Conveyor 1" and "Alarms").
- Use consistent spacing. Leave space for **future rungs**.
- Do not cross wires without a clear **crossing convention** (a dot marks a junction, a gap or hop marks a crossover).
- Keep the **title block** complete with project, drawing title, sheet number, revision, date, drafter, and approver.

#### 8.3 Title Block and Revision Control

| Field | Content |
| --- | --- |
| Project / machine | Name and number |
| Drawing title | For example "Control Circuit, Conveyor 1" |
| Sheet number and total | `7 of 32` |
| Revision and date | `Rev C, 2026-11-04` |
| Drawn / checked / approved | Initials |
| Standards applied | For example IEC 60204-1, NFPA 79 |
| Voltage and frequency | For example 480 V 3Ph 60 Hz, control 120 V |

---

### 9. Power Circuits vs Control Circuits on Drawings

A complete schematic set separates the high-energy **power circuit** from the low-energy **control circuit** but links them through the contactor.

| Aspect | Power Circuit | Control Circuit |
| --- | --- | --- |
| **Voltage** | Line voltage (for example 480 V three-phase) | Control voltage (for example 120 V AC or 24 V DC) |
| **Current** | High (motor load) | Low (coils, lamps, signals) |
| **Drawing style** | Three-line or single-line vertical diagram | Ladder diagram between two rails |
| **Devices** | Disconnect, fuses, contactor main contacts, overload heaters, motor | Pushbuttons, relays, coils, pilot lights, contacts |
| **Link** | Contactor main contacts | Contactor coil |
| **Conductor sizing** | Based on motor current and code | Based on control load and mechanical strength |

```mermaid
flowchart TD
    subgraph POWER[Power Circuit]
        SUP[Supply L1 L2 L3] --> DISC[Disconnect and Fuses]
        DISC --> KM[K1 Main Contacts]
        KM --> OLH[Overload Heaters F1]
        OLH --> MOT[Motor M1]
    end
    subgraph CONTROL[Control Circuit]
        DISC --> CPT[CPT]
        CPT --> CF[Secondary Fuse]
        CF --> LADDER[Ladder Rungs: STOP, START, seal-in, OL]
        LADDER --> COIL[K1 Coil]
    end
    COIL -. closes .-> KM
```

---

### 10. PLC Wiring Schematics and I/O Documentation

When a PLC replaces relay logic, the **line diagram** becomes two documents: a **PLC I/O wiring schematic** (hardware) and the **ladder program** (software).

#### 10.1 Input Wiring Schematic

Each field input is drawn from the power source through the device to the input terminal. For DC inputs the drawing shows sink or source wiring.

| Item | Documented |
| --- | --- |
| **Input device** | Tag, type, and contact form (NO or NC) |
| **Module and channel** | For example slot 2, channel 5 |
| **Address / tag** | For example `%I0.5` or `I:2/5` |
| **Wire numbers** | Both sides of each field wire |
| **Common / supply** | The power source and its protection |
| **Sinking or sourcing** | Module type and matching field wiring |

#### 10.2 Output Wiring Schematic

| Item | Documented |
| --- | --- |
| **Output device** | Coil, lamp, solenoid, or interposing relay |
| **Module and channel** | For example slot 3, channel 2 |
| **Address / tag** | For example `%Q0.2` or `O:3/2` |
| **Output type** | Relay, transistor, or triac |
| **Fuse** | Per-point or per-group protection |
| **Suppression** | Diode, RC snubber, or varistor for inductive loads |
| **Load voltage and current** | Rated values |

#### 10.3 I/O List Example

| Tag | Description | Address (IEC) | Module / Channel | Type | Field Contact | Wire No. | Terminal |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `S1_Stop` | STOP pushbutton | `%I0.0` | DI-1 / 0 | Input | NC | 201 | X1:3 |
| `S2_Start` | START pushbutton | `%I0.1` | DI-1 / 1 | Input | NO | 202 | X1:4 |
| `F1_OL` | Overload contact 95-96 | `%I0.2` | DI-1 / 2 | Input | NC | 203 | X1:5 |
| `K1_FB` | Contactor aux 13-14 | `%I0.3` | DI-1 / 3 | Input | NO | 204 | X1:6 |
| `K1_Cmd` | Contactor K1 coil | `%Q0.0` | DO-1 / 0 | Output | n/a | 301 | X2:1 |
| `H1_Run` | RUN pilot light | `%Q0.1` | DO-1 / 1 | Output | n/a | 302 | X2:2 |
| `H2_Fault` | FAULT pilot light | `%Q0.2` | DO-1 / 2 | Output | n/a | 303 | X2:3 |

#### 10.4 Converting a Hardwired Ladder Rung to PLC Logic

A hardwired rung translates directly:

| Hardwired Element | PLC Element |
| --- | --- |
| Pushbutton, limit switch, selector contacts | Input module point, read by contact instructions |
| Relay coil | Output point or internal (memory) bit |
| Relay contact (NO / NC) | Examine-if-closed / examine-if-open (XIC / XIO), or NO / NC contact in IEC ladder |
| Seal-in contact | Contact of the output bit in parallel with the start condition |
| Timer relay | TON / TOF / TP function block |
| Series contacts | AND |
| Parallel contacts | OR |

**Important translation rule:** the **field contact type (NO or NC)** and the **PLC instruction** (XIC or XIO) are independent choices. A field NC STOP contact reads TRUE when healthy and not pressed, so the program uses an examine-if-closed (XIC) on it to mean "STOP not active."

```text
 Hardwired:   | STOP(NC)   START(NO)    OL(NC)                       K1 |
|---]/[-------+---] [------]/[-------------------------( )-|
|             |  K1                                      |
|             +---] [                                    |

 PLC ladder:  | Stop_OK     Start_PB    OL_OK                      K1_Cmd |
| (field NC,  (field NO,  (field NC,                      |
|  XIC)        XIC)        XIC)                           |
|---] [-------+---] [------] [------------------------( )-|
|             |  K1_Cmd                                  |
|             +---] [                                    |
```

#### 10.5 Structured Text Equivalent

```iecst
(* Direct translation of the hardwired start/stop rung to Structured Text *)
VAR
    Stop_OK    : BOOL;   (* Field NC contact: TRUE = not pressed / healthy *)
    Start_PB   : BOOL;   (* Field NO contact: TRUE = pressed               *)
    OL_OK      : BOOL;   (* Field NC contact: TRUE = overload healthy      *)
    K1_Cmd     : BOOL;   (* Output to contactor coil K1                    *)
    H1_Run     : BOOL;   (* RUN lamp                                       *)
END_VAR

(* Series contacts = AND; parallel branch = OR; seal-in = own output bit *)
K1_Cmd := Stop_OK AND OL_OK AND (Start_PB OR K1_Cmd);

H1_Run := K1_Cmd;
```

[Inference] Because `K1_Cmd` appears on both sides of the assignment, the seal-in uses the value from the previous scan. This is the normal behavior, but evaluation order details vary between IEC 61131-3 runtimes, so test on the target platform.

#### 10.6 Documentation Principles for PLC Panels

- Keep the **hardwired safety circuit** (E-stop, guard interlocks) on its own drawing and show it independently of the PLC.
- Show **common and supply connections** for each module group, including fuses and suppression.
- Record **module part numbers**, firmware, and **IP or node addresses** in a separate network drawing.
- Keep the I/O list, the schematic, and the program tag database **synchronized**.

---

### 11. Common Circuit Patterns in Line Diagrams

| Pattern | Description | Key Elements |
| --- | --- | --- |
| **Start/Stop with seal-in** | Three-wire control circuit that holds itself in | NC STOP in series, NO START in parallel with the NO aux contact |
| **Jog / run** | A jog button that runs the motor only while pressed, defeating the seal-in | Jog button with an NC contact in the seal-in branch |
| **Multiple stations** | Several START buttons in parallel and several STOP buttons in series | Parallel NO, series NC |
| **Interlock** | A device blocks another from energizing | NC contact of one coil in series with another coil |
| **Sequential start** | Second motor starts only after the first is running | NO contact of the first contactor in the second coil's rung |
| **Timed sequence** | Delayed output after a trigger | On-delay timer coil and timed contact |
| **Hand-Off-Auto** | Selector chooses manual or automatic control | Selector contact blocks combined with start/stop and auto-request contacts |
| **Alarm with reset** | Latched fault until acknowledged | Latching relay or seal-in with an NC reset button |
| **Emergency stop chain** | Hardwired series chain that drops control power | E-stop NC contacts in series, safety relay |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, sans-serif" font-size="12">
<title>Multiple-Station Start/Stop Circuit (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Multiple-Station Start/Stop Circuit (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="40" y1="50" x2="40" y2="330" stroke-width="3" />
<line x1="740" y1="50" x2="740" y2="330" stroke-width="3" />
<line x1="40" y1="130" x2="100" y2="130" />
<line x1="100" y1="116" x2="100" y2="144" />
<line x1="120" y1="116" x2="120" y2="144" />
<line x1="94" y1="142" x2="126" y2="118" />
<line x1="120" y1="130" x2="180" y2="130" />
<line x1="180" y1="116" x2="180" y2="144" />
<line x1="200" y1="116" x2="200" y2="144" />
<line x1="194" y1="142" x2="226" y2="118" />
<line x1="200" y1="130" x2="300" y2="130" />
<line x1="300" y1="116" x2="300" y2="144" />
<line x1="320" y1="116" x2="320" y2="144" />
<line x1="320" y1="130" x2="460" y2="130" />
<line x1="350" y1="130" x2="350" y2="190" />
<line x1="350" y1="190" x2="380" y2="190" />
<line x1="380" y1="176" x2="380" y2="204" />
<line x1="400" y1="176" x2="400" y2="204" />
<line x1="400" y1="190" x2="430" y2="190" />
<line x1="430" y1="190" x2="430" y2="130" />
<line x1="350" y1="130" x2="350" y2="250" />
<line x1="350" y1="250" x2="380" y2="250" />
<line x1="380" y1="236" x2="380" y2="264" />
<line x1="400" y1="236" x2="400" y2="264" />
<line x1="400" y1="250" x2="430" y2="250" />
<line x1="430" y1="250" x2="430" y2="190" />
<line x1="460" y1="116" x2="460" y2="144" />
<line x1="480" y1="116" x2="480" y2="144" />
<line x1="454" y1="142" x2="486" y2="118" />
<line x1="480" y1="130" x2="680" y2="130" />
<circle cx="700" cy="130" r="20" />
<line x1="720" y1="130" x2="740" y2="130" />
<line x1="300" y1="130" x2="300" y2="130" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="110" y="104">STOP 1 (NC)</text>
<text x="200" y="104">STOP 2 (NC)</text>
<text x="310" y="104">K1 aux (NO)</text>
<text x="390" y="170">START 1 (NO)</text>
<text x="390" y="230">START 2 (NO)</text>
<text x="470" y="104">OL (NC)</text>
<text x="700" y="134" font-weight="bold">K1</text>
<text x="390" y="310">STOP buttons in series (any one stops). START buttons in parallel (any one starts).</text>
<text x="390" y="328">The K1 seal-in contact is wired in parallel with the START buttons.</text>
</g>
</svg>

[Inference] The diagram above is schematic. The seal-in contact and the two START buttons form a three-branch parallel group between the STOP chain and the OL contact. Check real drawings for exact node placement.

---

### 12. Verification, Commissioning, and Maintenance Use

#### 12.1 Drawing Review Checklist

| Check | Question |
| --- | --- |
| Symbols | Are all symbols from a single standard and listed in the legend? |
| Tags | Does each device have a unique tag, matching the panel label and BOM? |
| Coil-contact consistency | Does every contact tag correspond to a coil, and does every coil have its contacts cross-referenced? |
| Wire numbers | Is each node numbered once, with the same number at both ends? |
| Safety | Are stop, E-stop, and overload contacts NC and in series? Are interlocks present where needed? |
| Grounding | Are switches on the hot side and coils on the grounded side, with a single bond point? |
| Protection | Are all circuits protected by correctly rated fuses or breakers? |
| Cross-references | Are sheet and rung references up to date? |
| Sequence | Does the drawing produce the documented sequence of operation? |
| Revision | Is the revision block current and is the drawing set complete? |

#### 12.2 Using Drawings for Troubleshooting

| Technique | Description |
| --- | --- |
| **Voltage across a device** | In a series circuit, an open device shows full rail voltage across it. Good closed devices show near zero |
| **Wire-number tracing** | Use wire numbers to find both ends of a conductor without untangling the duct |
| **Rung isolation** | Test one rung at a time, starting at the output and working back toward the rail |
| **Half-split method** | In a long series rung, measure at the midpoint to locate the open device quickly |
| **Cross-reference search** | Find all contacts of a coil to see what else the coil affects |
| **Compare with as-built notes** | Check that field changes appear on the drawing |

**Key Points**

- Lock out and verify zero energy before touching wiring. Troubleshooting with power on follows the applicable energized-work procedures and PPE rules.
- Use a meter, not assumptions. Drawing shows the intended circuit, and reality may differ if modifications were not recorded.
- Mark up changes on the drawing as they occur, then issue a new revision.

#### 12.3 Simulation and Software Tools

| Tool Type | Use |
| --- | --- |
| **Electrical CAD (ECAD) packages** | Automatic wire numbering, cross-references, BOM, terminal plans, and reports. Examples include EPLAN, AutoCAD Electrical, and SEE Electrical |
| **PLC programming software** | Imports the I/O list, simulates ladder logic before commissioning |
| **Circuit simulators** | Verify relay logic behavior before building |
| **PDF / document management** | Controlled release and revision tracking |

[Inference] Tool names and capabilities change with versions. Check the vendor documentation for the current feature set.

---

### 13. Common Errors and Pitfalls

| Error | Consequence | Prevention |
| --- | --- | --- |
| **Drawing a device in its energized state** | Misreading the logic and incorrect wiring | Always draw devices in the shelf state |
| **Inconsistent coil and contact tags** | Contacts do not respond to the intended coil | Use a single tag and a cross-reference check |
| **Two loads in series on one rung** | Voltage divides and neither load works reliably | One load per rung, or parallel loads |
| **Switch on the neutral side of the coil** | A ground fault can energize the coil, bypassing the switch | Switches on the hot side, coil tied to the grounded rail |
| **Missing overload or STOP contact in the circuit** | Loss of protection | Use the review checklist and sequence of operation |
| **NO instead of NC for stop devices** | A broken wire does not stop the machine | Stops, E-stops, and overloads are NC |
| **Duplicate or missing wire numbers** | Wrong wire connected during build or repair | Automated numbering and a drawing check |
| **Sneak circuits** | Unintended current paths energize a coil or bypass a device | Check parallel paths and shared nodes for backfeed [Inference: more common in complex hardwired circuits with several voltage sources] |
| **Forgotten suppression on inductive loads** | Contact wear, electrical noise, damaged outputs | Specify diodes, snubbers, or varistors on the drawing |
| **Out-of-date revision in the panel** | Troubleshooting uses the wrong drawing | Revision control and an as-built update |

---

### 14. Standards Overview

| Standard | Scope |
| --- | --- |
| **IEC 60617** | Graphical symbols for diagrams |
| **IEC 61082-1** | Preparation of documents used in electrotechnology |
| **IEC 81346-1 / -2** | Structuring principles and reference designations |
| **IEC 60204-1** | Electrical equipment of machines, including documentation requirements |
| **NFPA 79** | Electrical standard for industrial machinery, including diagram and marking requirements |
| **ANSI / IEEE 315 / CSA Z99** | Graphic symbols for electrical and electronics diagrams |
| **NEMA ICS 19** | Diagrams, device designations, and symbols for industrial control |
| **IEEE 91** | Graphic symbols for logic functions |
| **ISO 1219-1 / -2** | Fluid power symbols and circuit diagrams |
| **UL 508A** | Industrial control panels, including schematic requirements for listing |
| **IEC 61131-3** | PLC programming languages, including ladder diagram (LD) |
| **ISO 128 / ASME Y14.44** | General drawing and reference designation practices |

Confirm current editions and local adoption before applying any standard to a design.

---

**Conclusion**

Line diagrams and ladder wiring schematics are the language of control circuit design. The line diagram expresses *logic*: two rails, one load per rung, switching devices on the hot side, and every device drawn at rest. The ladder wiring schematic adds the information needed to build and maintain the system: consistent device tags, wire numbers per electrical node, terminal designations, and cross-references from each coil to its contacts. Reading a diagram systematically, from the rails to a single rung and then outward through cross-references, makes troubleshooting fast and reliable. The same conventions carry directly into PLC work, where the hardwired rung becomes a ladder program and the schematic becomes an I/O wiring diagram and tag list. Controlled revisions, a complete legend, and a drawing set that matches the panel as built keep the documentation trustworthy for the life of the machine.

---

**Related Topics**

- Ladder logic programming fundamentals (XIC, XIO, OTE, seal-in, one-shots)
- Motor control circuits: start/stop, jogging, reversing, and sequencing
- Pushbuttons, selector switches, and pilot lights
- Electromechanical relays and contactors
- Control transformers and control power
- PLC I/O wiring: sinking and sourcing, interposing relays
- Reference designation systems (IEC 81346) and tagging standards
- Electrical CAD (ECAD) for control panel design
- Emergency stop and safety circuit schematics
- Control panel layout, wiring practice, and UL 508A requirements