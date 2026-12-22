## From Hardwired Relays to the First PLC

Before the Programmable Logic Controller (PLC) existed, discrete manufacturing logic was implemented as physical wiring between electromechanical devices. A PLC is a ruggedized, stored-program digital controller that executes control logic repeatedly and drives industrial inputs and outputs directly. This topic traces the transition between the two: how relay panels worked, why they became unsustainable, what the 1968 General Motors specification demanded, who answered it, and which design decisions of the first PLCs still shape the technology today.

Dates, names, and attributions in historical accounts vary between sources. Specific years and priority claims below are approximate and should be verified against primary documentation when precision matters.

**Key Points**

- Hardwired relay panels defined control behavior by physical wiring, so every logic change required rewiring.
- Annual automotive model changeovers made relay panel redesign a major recurring cost and drove demand for a reprogrammable alternative.
- The 1968 General Motors (GM) Hydra-Matic Division specification described a solid-state, reprogrammable, plant-hardened controller that maintenance electricians could program and troubleshoot.
- The Modicon 084 (c. 1969) is widely cited as the first commercially delivered PLC, and Allen-Bradley developed a competing programmable controller in the same period.
- Early PLCs mimicked relay ladder diagrams and scan-based execution so that existing plant personnel could adopt them with minimal retraining.
- The design conventions set in these first products (ladder logic, scan cycle, rugged isolated I/O, retentive memory) persist in current controllers.

---

### Hardwired Relay Control

#### Electromechanical Relay Fundamentals

An electromagnetic relay uses a small coil current to move an armature that opens or closes one or more sets of contacts. This provides three useful properties for control:

- **Isolation:** The coil circuit is electrically separate from the contact circuit.
- **Amplification:** A low-power signal can switch a higher-power load.
- **Multiplication:** One coil can operate several contacts simultaneously.

| Component | Function in a Relay Panel |
| --- | --- |
| Control relay | General-purpose logic element with one coil and several contact sets |
| Contactor | Heavy-duty relay that switches motor or heater power |
| Motor starter | Contactor combined with an overload relay |
| Timing relay | Provides on-delay or off-delay using pneumatic, motor-driven, or thermal mechanisms |
| Latching relay | Mechanically holds position after the coil is de-energized |
| Counter (electromechanical) | Increments a mechanical register on each pulse |
| Drum sequencer | Rotating cylinder with adjustable cams that closes contacts in a fixed sequence |
| Stepping switch | Advances through contact positions one step per pulse |
| Pushbuttons, selector switches | Operator inputs |
| Limit, pressure, float, and proximity switches | Machine and process inputs |
| Solenoid valves, pilot lights, and horns | Typical outputs |

#### Contact Conventions

- **Normally Open (NO):** The contact is open when the coil is de-energized and closes when energized.
- **Normally Closed (NC):** The contact is closed when the coil is de-energized and opens when energized.
- A contact's state is determined by its own coil, so a single coil can drive many NO and NC contacts at distant points in a circuit.

#### Boolean Behavior of Relay Circuits

Relay circuits implement Boolean algebra directly:

| Wiring Pattern | Boolean Function |
| --- | --- |
| Contacts in series | AND |
| Contacts in parallel | OR |
| Normally closed contact | NOT |
| Seal-in (holding) contact in parallel with a start contact | Memory (latch) |

A relay coil $Y$ controlled by contacts $A$, $B$, and $C$ in the pattern $(A \land B) \lor C$ can be written as:

$$Y = (A \cdot B) + C$$

The classic start/stop seal-in circuit is a first-order memory element:

$$Y_{next} = (START + Y)\cdot \overline{STOP}$$

#### Ladder Schematic Representation

Relay logic was documented with ladder schematics: two vertical power rails (L1 and L2) with horizontal rungs between them. Each rung contains input contacts on the left and an output coil on the right. Electricians learned this notation as the standard way to read and troubleshoot machines.

**Example**

A three-wire motor start/stop circuit with overload protection:

```plaintext
 L1 |--+--[ START_PB (NO) ]--+--[/ STOP_PB (NC) ]--[/ OL (NC) ]--( M1 )--| L2
|  |                      |
|  +--[ M1 aux (NO) ]-----+
```

**Output**

| Step | Event | Coil M1 |
| --- | --- | --- |
| 1 | Idle | De-energized |
| 2 | START pressed | Energized, and the M1 auxiliary contact closes |
| 3 | START released | Remains energized through the seal-in contact |
| 4 | STOP pressed | De-energized, and the seal-in is broken |
| 5 | Overload trips during run | De-energized until the overload is reset |

#### Relay Panel Construction Practice

- Relays were mounted on DIN rails or panel backplates in enclosures.
- Point-to-point wiring connected terminals according to a hand-drawn or drafted schematic.
- Wire numbers, terminal strip labels, and ferrules were used to keep large panels traceable.
- Panels for complex machines held hundreds to thousands of relays, plus timers, counters, and stepping switches.

---

### Limitations That Motivated Change

| Limitation | Impact |
| --- | --- |
| Rewiring for every logic change | Changes were slow, labor-intensive, and a source of wiring errors |
| Panel size and heat | Large cabinets consumed floor space and required ventilation |
| Mechanical wear | Contacts pitted, welded, or stuck, and coils burned out |
| Troubleshooting time | Tracing faults through large panels was slow, especially with poor documentation |
| Limited functionality | No arithmetic, data storage, or data reporting beyond simple counters and timers |
| Documentation drift | Field modifications often were not reflected in drawings |
| Costly retooling | Each new model year or product variant required new panel design, build, and debugging |
| Poor scalability | Logic complexity grew roughly with the number of relays, and wiring complexity grew faster |

The cost and delay of model-year changeovers in automotive manufacturing was the most visible pressure. Automakers reportedly scrapped or substantially rebuilt relay panels when production lines changed [Inference: exact scrap rates and costs vary by plant and are not reliably documented in primary sources].

#### Intermediate Technologies Before the PLC

- **Solid-state (static) logic modules:** Transistor or diode-based gates removed moving parts and reduced size. However, logic was still defined by wiring, so changes still required rewiring, and some early products had limited noise immunity in factory environments [Inference: noise immunity varied by manufacturer and generation].
- **Computer-based control (late 1950s–1960s):** Minicomputers and mainframes could run stored programs, but they were costly, sensitive to the environment, and required specialist programmers rather than plant electricians.
- **Numerical control:** Demonstrated that machine behavior could be driven by data, which supported the idea that logic could also be stored in memory.

The gap that remained was a **stored-program controller built for the plant floor and maintainable by plant personnel**.

---

### The 1968 GM Specification

In 1968, the Hydra-Matic Division of General Motors issued a request for a standard machine controller. The wording varies between accounts, but the commonly cited requirements are:

| Requirement | Engineering Rationale |
| --- | --- |
| Solid-state, no moving parts in the logic | Eliminate contact wear |
| Programmable and reprogrammable without rewiring | Allow in-plant changeovers |
| Easily maintained and repaired, preferably with modular plug-in units | Reduce downtime |
| Capable of surviving the industrial environment | Heat, dust, vibration, humidity, and electrical noise |
| Smaller than a relay panel | Save floor space |
| Able to communicate with a central data collection system | Support production data capture |
| Price competitive with relay and solid-state alternatives | Economic justification |
| Inputs of 120 VAC | Interface with existing field devices |
| Outputs capable of driving loads such as motor starters and solenoids at around 120 VAC and 2 A | Avoid interposing relays for most loads |
| Expandable at minimum cost, with memory expandable to at least 4K | Allow growth without replacement |

A central requirement was **usability by existing personnel**: the controller had to be understandable to the electricians and technicians who maintained the relay panels, not only to computer specialists.

---

### The First PLCs

#### Bedford Associates and the Modicon 084

- Bedford Associates, a small engineering firm in Massachusetts, responded to the GM request. Individuals commonly credited include Richard "Dick" Morley, Michael Greenberg, Tom Boissevain, Jonas Landau, and George Schwenk.
- The firm designated the project as its 84th, which is the commonly cited origin of the name **Modicon 084**. The company was later organized as Modicon (Modular Digital Controller).
- The first unit is generally dated to around 1969, with early deliveries to GM.
- Morley is frequently called the "father of the PLC."

#### Allen-Bradley

- Allen-Bradley (Milwaukee) developed a programmable controller of its own at about the same time, commonly cited as the Bulletin 1774 PLC from the early 1970s.
- The term "Programmable Logic Controller" is often attributed to Allen-Bradley, although attribution varies by source. The earlier generic term was "programmable controller" (PC), which later conflicted with "personal computer."

#### Other Early Entrants

- Several other manufacturers introduced programmable controllers during the early 1970s, and European and Japanese vendors followed within a few years. Specific product names and dates differ by source, so verify them before citing them.

---

### Architecture of the Early PLC

#### Functional Blocks

| Block | Role |
| --- | --- |
| Processor (CPU) | Interprets the user program and manages I/O updates |
| Program memory | Stores user logic, often core memory in very early units and later semiconductor memory |
| Data memory | Stores I/O image, internal relays, timers, and counters |
| Input modules | Condition and isolate field signals |
| Output modules | Drive field loads |
| Power supply | Provides regulated DC to internal circuits |
| Programming terminal | Device used to enter, edit, and monitor the program |
| Rack/backplane | Mechanical and electrical bus for modular construction |

#### Early Implementation Details

- Processors were often built from discrete TTL logic, and designs using single-chip microprocessors became practical in the mid-to-late 1970s.
- Early units had a limited instruction set focused on bit-level logic, timers, and counters, and arithmetic and data handling were added over later generations.
- Memory was small by modern standards, commonly cited in the range of a few kilobytes of words in early products.
- Programming was done with dedicated hardware terminals, including handheld and keyboard-based units, before personal computers became available.

#### Input and Output Interfacing

Field signals are electrically noisy and hazardous to logic circuits, so I/O modules typically included:

- **Optical isolation (optocouplers)** between field wiring and internal logic
- **Input filtering** to reject contact bounce and noise
- **Status indicators** (LEDs) for each point
- **Replaceable modules** to shorten repair time
- **Discrete output stages** using triacs for AC loads, transistors for DC loads, and small relays for mixed or isolated loads

---

### The Scan Cycle

The PLC replaced the *simultaneous* operation of relay wiring with a *sequential* repetitive evaluation. The processor performs these steps in a loop:

1. **Input scan:** Copy the state of physical inputs to an input image table.
2. **Program scan:** Execute the user program from first rung to last, using the image tables.
3. **Output scan:** Copy the resulting output image table to physical outputs.
4. **Housekeeping and communications:** Service diagnostics, programming-terminal communication, and similar tasks.

```mermaid
flowchart LR
    A["Read physical inputs"] --> B["Store in input image table"]
    B --> C["Execute program, rung 1 to rung N"]
    C --> D["Update output image table"]
    D --> E["Write physical outputs"]
    E --> F["Housekeeping and communications"]
    F --> A
```

The total scan time is approximately:

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{overhead}$$

**Example**

Assume illustrative values (not from any specific product): input scan 0.5 ms, program execution 3.0 ms, output scan 0.5 ms, overhead 1.0 ms.

**Output**

$$T_{scan} = 0.5 + 3.0 + 0.5 + 1.0 = 5.0\ \text{ms}$$

The logic is therefore re-evaluated about 200 times per second.

#### Relay Logic vs. Scan-Based Logic

| Aspect | Relay Panel | PLC |
| --- | --- | --- |
| Evaluation | Parallel, effectively continuous | Sequential and cyclic |
| Response to an input change | Limited by relay pull-in time (milliseconds) | Up to one scan plus input filter delay in the worst case |
| Order of rungs | Does not affect behavior | Can affect behavior because rung order determines when values are updated |
| Logic change | Physical rewiring | Program edit |
| Memory | Seal-in circuits and latching relays | Memory bits and registers |

The dependence on rung order is a significant conceptual difference. In a relay panel all rungs "execute" simultaneously, whereas in a PLC a coil energized in an upper rung can affect a later rung within the same scan, but a change to an earlier rung from a later one takes effect only on the next scan. [Inference: exact update semantics differ by platform and execution model, so confirm the behavior for the specific controller.]

---

### Translating Relay Logic into PLC Programs

#### Why Ladder Diagram Was Chosen

The first PLC programming language reproduced relay ladder notation. This choice had three practical effects:

- Existing electricians could read and edit programs with little retraining.
- Existing schematics could be converted nearly rung-for-rung.
- Acceptance risk was reduced because the "program" looked like the "panel" it replaced.

#### Symbol Mapping

| Relay Element | PLC Ladder Equivalent |
| --- | --- |
| NO contact | Examine-if-closed or XIC (Allen-Bradley), Normally Open contact (IEC) |
| NC contact | Examine-if-open or XIO (Allen-Bradley), Normally Closed contact (IEC) |
| Relay coil | Output energize (OTE or IEC coil) |
| Latching relay | Set/Reset (latch/unlatch) coils |
| Timing relay | On-delay or off-delay timer instruction |
| Electromechanical counter | Count-up or count-down instruction |
| Auxiliary contact of own coil | Contact referencing the output's address or tag |

#### Conversion Example

The following relay circuit controls a pump. The pump runs when the START pushbutton is pressed and keeps running until STOP is pressed or a low-level float switch opens. The float switch is wired normally closed so a broken wire stops the pump (fail-safe convention).

Relay form:

```plaintext
 L1 |--+--[ START (NO) ]--+--[/ STOP (NC) ]--[ LEVEL_OK (NC wiring) ]--( PUMP_RELAY )--| L2
|  |                   |
|  +--[ PUMP_RELAY aux (NO) ]
```

PLC ladder equivalent, using symbolic addresses and treating `STOP` and `LEVEL_OK` as inputs wired so they read TRUE when healthy:

```plaintext
|--+--[ START ]--------+--[ STOP_OK ]--[ LEVEL_OK ]--( PUMP )--|
|  |                   |
|  +--[ PUMP ]---------+
```

Equivalent Boolean expression:

$$PUMP = (START + PUMP)\cdot STOP\_OK \cdot LEVEL\_OK$$

**Output**

| START | PUMP (previous) | STOP_OK | LEVEL_OK | PUMP (next) |
| --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 1 | 0 | 1 | 0 | 0 |

#### Timer Conversion Example

A pneumatic on-delay timing relay set to 5 seconds becomes an on-delay timer instruction with a 5-second preset:

```plaintext
|--[ MOTOR_RUN ]--[TON T1, PT := 5 s]--|
|--[ T1.Q ]--( CONVEYOR_ENABLE )--|
```

**Output**

`CONVEYOR_ENABLE` becomes TRUE 5 seconds after `MOTOR_RUN` becomes TRUE and returns to FALSE as soon as `MOTOR_RUN` drops. Exact timer accuracy depends on the scan time and the platform's timer implementation.

---

### Design Features That Defined the PLC

| Feature | Purpose |
| --- | --- |
| Stored program, reprogrammable | Eliminate rewiring |
| Modular, plug-in I/O | Fast repair and flexible configuration |
| Optically isolated, filtered I/O | Survive electrical noise |
| Direct connection to industrial voltages | Remove the need for many interposing relays |
| Retentive or battery-backed memory | Retain program and selected data across power loss |
| Status indicators per I/O point | Allow fast visual troubleshooting |
| Online monitoring and forcing | Allow maintenance personnel to observe and test the live program (forcing should be used with caution and under safe procedures) |
| Rugged enclosures and wide temperature tolerance | Operate on the plant floor |
| Deterministic scan | Provide predictable response for sequential logic |

---

### Comparison: Hardwired Relay Panel vs. First-Generation PLC

| Criterion | Relay Panel | First-Generation PLC |
| --- | --- | --- |
| Logic definition | Wiring | Stored program |
| Modification effort | High, involves rewiring and retesting | Low, edit and download or enter the program |
| Physical size | Large | Substantially smaller |
| Moving parts in logic | Many | None in the logic solver |
| Documentation | Schematics that are often out of date | Program listing that can be printed and archived |
| Debugging | Meter and wire tracing | Status indicators, monitoring, and forcing |
| Data handling | Minimal | Counters, timers, and over generations arithmetic and data transfer |
| Initial cost for small logic counts | Often lower | Often higher |
| Cost at high logic complexity | Rises steeply | More favorable, as cost scales mostly with I/O count |
| Failure mode | Contact and coil wear | Electronic and software faults, with different diagnostics |
| Noise immunity | Naturally high | Dependent on I/O design and installation practice |

A common rule of thumb in that era held that PLCs became economical against relays once a panel exceeded a modest number of relays, often cited as roughly a dozen [Unverified: the threshold varied by period, vendor, and application].

---

### Adoption and Early Impact

- **Automotive first:** GM and other automakers adopted programmable controllers on transfer lines and assembly systems, where changeover cost was highest.
- **Spread to other discrete industries:** Packaging, material handling, machine tools, and general machinery followed.
- **Training model:** Vendors trained maintenance staff in ladder programming, which helped shift ownership of control logic from panel builders to plant personnel.
- **Ecosystem growth:** Competition led to larger memories, more instructions, analog I/O, PID functions, and communications. A serial protocol, Modbus, was introduced by Modicon in 1979, and it remains widely used.
- **Parallel evolution of process control:** Distributed Control Systems for continuous industries emerged in the mid-1970s, and PLC and DCS capabilities have since overlapped increasingly.

#### Standardization Follow-On

Because early PLCs were vendor-specific, programs and skills were not portable. The IEC 61131 series, including IEC 61131-3 for programming languages, later defined a common framework with Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, and (in earlier editions) Instruction List.

---

### Milestone Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="100%" role="img" aria-label="Timeline from relay control to the first PLC (svg_diagram)">
<title>From Relay Panels to the First PLC (svg_diagram)</title>
<text x="480" y="30" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="currentColor">From Relay Panels to the First PLC (svg_diagram)</text>
<line x1="40" y1="170" x2="920" y2="170" stroke="#888888" stroke-width="3" />
<line x1="100" y1="170" x2="100" y2="120" stroke="#888888" />
<circle cx="100" cy="170" r="6" fill="#2b7bd6" />
<text x="100" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1830s</text>
<text x="100" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Electromagnetic</text>
<text x="100" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">relay appears</text>
<line x1="250" y1="170" x2="250" y2="220" stroke="#888888" />
<circle cx="250" cy="170" r="6" fill="#2b7bd6" />
<text x="250" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Early 1900s</text>
<text x="250" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Unit drive and</text>
<text x="250" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">relay control panels</text>
<line x1="400" y1="170" x2="400" y2="120" stroke="#888888" />
<circle cx="400" cy="170" r="6" fill="#2b7bd6" />
<text x="400" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1950s-60s</text>
<text x="400" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Solid-state logic</text>
<text x="400" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">and early computers</text>
<line x1="550" y1="170" x2="550" y2="220" stroke="#888888" />
<circle cx="550" cy="170" r="6" fill="#2b7bd6" />
<text x="550" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1968</text>
<text x="550" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">GM Hydra-Matic</text>
<text x="550" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">specification</text>
<line x1="700" y1="170" x2="700" y2="120" stroke="#888888" />
<circle cx="700" cy="170" r="8" fill="#d6492b" />
<text x="700" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">c. 1969</text>
<text x="700" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Modicon 084</text>
<text x="700" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">first PLC delivered</text>
<line x1="850" y1="170" x2="850" y2="220" stroke="#888888" />
<circle cx="850" cy="170" r="6" fill="#2b7bd6" />
<text x="850" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">1970s</text>
<text x="850" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Competing PLCs and</text>
<text x="850" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">microprocessor designs</text>

<text x="480" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Spacing is not to scale. The red marker denotes the first PLC.</text>

</svg>

---

### Process Flow of the Transition

```mermaid
flowchart TD
    A["Relay panel limits: rewiring, size, wear"] --> B["Automotive model-year changeovers raise cost"]
    B --> C["1968 GM specification"]
    C --> D["Bedford Associates: Modicon 084"]
    C --> E["Allen-Bradley programmable controller"]
    D --> F["Ladder language mimics relay schematics"]
    E --> F
    F --> G["Rugged modular I/O and scan-cycle execution"]
    G --> H["Adoption in automotive, then other industries"]
    H --> I["Microprocessors, networking, IEC 61131-3 standardization"]
```

---

### Practical Implications for Today's Engineers

- **Reading legacy documentation:** Older machines may include relay schematics or early PLC listings, and knowing the ladder-to-relay mapping helps in interpretation and migration.
- **Scan awareness:** Habits from relay thinking (simultaneous execution) can cause logic errors in a PLC. Check rung order, one-shot behavior, and the use of the same output coil in multiple places.
- **Fail-safe wiring:** The relay-era convention of wiring stop and safety devices normally closed remains good practice, since a broken wire then produces a safe stop.
- **Migration projects:** Converting relay panels or early PLCs to modern controllers usually involves documenting existing behavior first, including timing and interlocks that were implicit in the hardware.
- **Preserving intent:** Relay panels often relied on contact response times or wiring side effects. Those hidden behaviors should be identified and tested rather than assumed.
- **Safety functions:** Safety logic that was historically hardwired is normally subject to functional safety standards, and it should not be moved into standard PLC logic without a formal safety assessment.

---

### Common Misconceptions

- **"The first PLC was a general-purpose computer."** It was a purpose-built, relay-replacement controller designed for electricians, not a repurposed computer.
- **"PLCs execute all rungs at once like relays."** PLCs scan sequentially, so ordering and scan time matter.
- **"The Modicon 084 and the Allen-Bradley PLC were the same product."** They were separate developments in the same period, and credit for the "first PLC" depends on the criteria used (first built, first delivered, first sold, or first commercially successful).
- **"PLCs eliminated relays entirely."** Relays and contactors remain in use for power switching, isolation, and hardwired safety circuits.

---

**Conclusion**

The PLC was a direct response to the cost of changing hardwired relay logic. The 1968 GM specification translated that cost into concrete requirements: solid-state reliability, reprogrammability, plant ruggedness, modular maintenance, and a form that existing electricians could understand. The Modicon 084 and the contemporaneous Allen-Bradley controller met those needs by combining a stored-program processor with relay-style ladder notation, isolated industrial I/O, and a cyclic scan. Those early choices explain many conventions in current practice, from ladder diagrams to normally closed stop wiring. Specific dates, product names, and attributions vary by source, and behavior of any particular controller may vary by vendor, model, and firmware.

**Related Topics**

- Relay Ladder Logic and Schematic Reading
- PLC Scan Cycle and Execution Model
- PLC Hardware Architecture and Rack Layout
- Discrete Input and Output Module Design
- Boolean Logic and Seal-In Circuits
- IEC 61131-3 Programming Languages
- Timers and Counters from Relay to PLC Instructions
- Migrating Legacy Relay Panels to PLCs
- Fail-Safe Wiring and Safety Relay Concepts
- Modbus and Early PLC Communication Protocols
- Distributed Control Systems vs. PLCs