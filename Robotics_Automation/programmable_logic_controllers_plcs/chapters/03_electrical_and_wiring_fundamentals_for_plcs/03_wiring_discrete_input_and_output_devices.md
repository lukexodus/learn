## Wiring Discrete Input and Output Devices


### Overview

**Discrete (digital) I/O** points handle signals that have only two states: ON/OFF, open/closed, energized/de-energized, or 1/0. Discrete **input devices** report the state of the machine or process to the Programmable Logic Controller (PLC), while discrete **output devices** carry out the controller's decisions by switching power to loads such as lamps, solenoids, relays, contactors, and motor starters.

Correct wiring of these devices is fundamental to a reliable control system. It determines whether the PLC reads field signals correctly, whether loads operate as commanded, whether the system remains safe under fault conditions, and how quickly a technician can diagnose a problem. Wiring errors are among the most common causes of commissioning delays and intermittent faults.

This topic covers device types, wiring topologies, sinking/sourcing conventions, contact and sensor wiring, output load wiring, protection, grounding and shielding, documentation, testing, and troubleshooting. Specific terminal names, voltage ranges, current ratings, and colour codes vary by manufacturer, module family, and regional standards; the module datasheet and installation manual are always the definitive references.

**Key Points**

- Discrete inputs convert a field voltage into a logic-level signal through an isolated interface circuit.
- Discrete outputs use relay, transistor, or triac switching elements, each with distinct load compatibility.
- The wiring topology (sinking or sourcing, common grouping, supply voltage) must match both the module and the field device.
- Protection (fusing, suppression, isolation) and good cable practice are essential for reliability and safety.
- Fail-safe design, such as wiring stop functions with normally closed contacts, is a wiring-level design decision, not only a programming one.

---

### Discrete Signal Fundamentals

A discrete signal is interpreted by comparing the input voltage or current against fixed thresholds.

| State | Typical 24 V DC Input Interpretation |
| --- | --- |
| ON (logic 1) | Voltage above the on-threshold (approximately 15 V or more) |
| OFF (logic 0) | Voltage below the off-threshold (approximately 5 V or less) |
| Undefined region | Between thresholds; behavior not guaranteed |

[Inference] Exact thresholds differ between modules; the region between the OFF and ON thresholds is not guaranteed to produce a stable reading and should be avoided by design.

The input current drawn by a discrete input point can be approximated by:

$$I_{in} = \frac{V_{applied} - V_{drop}}{R_{internal}}$$

where $V_{drop}$ represents the forward drop of the interface components and $R_{internal}$ the effective internal resistance. Many modules use constant-current input stages, so this formula is only a simplification.

### Categories of Discrete Field Devices

#### Discrete Input Devices

| Device Type | Description | Wiring Style |
| --- | --- | --- |
| Pushbuttons | Momentary contacts for start, stop, reset, jog | 2-wire dry contact |
| Selector switches | Maintained multi-position contacts | 2-wire per contact block |
| Limit switches | Mechanical position detection | 2-wire dry contact |
| Relay/contactor auxiliary contacts | Feedback of motor starter or relay state | 2-wire dry contact |
| Float switches / pressure switches / thermostats | Process condition detection | 2-wire dry contact |
| Emergency stop pushbuttons | Safety-related stop devices | Dual-channel or NC contacts (see Safety section) |
| Inductive/capacitive proximity sensors | Electronic non-contact detection | 2-, 3-, or 4-wire electronic |
| Photoelectric sensors | Optical detection | 3- or 4-wire electronic |
| Magnetic reed switches | Cylinder position sensing | 2-wire (or electronic variants with LED) |

#### Discrete Output Devices

| Device Type | Description | Typical Switching Element |
| --- | --- | --- |
| Indicator lamps / LED pilot lights | Visual status | Transistor, triac, or relay |
| Solenoid valves | Pneumatic/hydraulic/fluid control | Transistor (DC), triac (AC), or relay |
| Relay coils / interposing relays | Signal isolation and power amplification | Transistor or relay |
| Contactor and motor starter coils | Motor and heavy load switching | Relay or triac; interposing relay for large coils |
| Alarm horns / buzzers / beacons | Audible/visual alerts | Any, matched to voltage |
| Small DC motors, brakes, clutches | Actuation | Transistor (with protection) or relay |
| Drive control inputs (run, fault reset) | Command to a variable frequency drive | Relay or transistor |

### Types of Contacts and Sensors

#### Dry Contacts vs. Powered (Electronic) Devices

- **Dry (potential-free) contact:** A purely mechanical switch that provides no voltage of its own. The PLC input circuit or an external supply provides the sensing voltage. Examples: pushbuttons, limit switches, relay contacts.
- **Electronic (active) sensor:** Contains internal circuitry that requires a power supply and provides a switched output, typically PNP or NPN transistor type. Examples: proximity and photoelectric sensors.

#### Normally Open (NO) and Normally Closed (NC)

- **NO contact:** Open when at rest; closes when actuated.
- **NC contact:** Closed when at rest; opens when actuated.

#### 2-Wire, 3-Wire, and 4-Wire Sensors

| Type | Connections | Notes |
| --- | --- | --- |
| 2-wire DC | Supply/signal in series with the load (input) | Draws residual current when OFF; can cause leakage issues |
| 3-wire DC | +V, 0 V, signal | Most common; PNP or NPN output |
| 4-wire DC | +V, 0 V, NO signal, NC signal (or complementary outputs) | Provides both output states |

### Sinking and Sourcing Conventions

The terms describe the direction of conventional current flow at the terminal.

- **Sourcing:** The terminal provides (sources) current to the external circuit.
- **Sinking:** The terminal receives (sinks) current from the external circuit.

A complete DC circuit requires one side to source and the other to sink.

```mermaid
flowchart TD
    A[Identify Field Device Output Type] --> B{PNP or NPN or Dry Contact?}
    B -- PNP / Sourcing device --> C[Use Sinking Input Module]
    B -- NPN / Sinking device --> D[Use Sourcing Input Module]
    B -- Dry Contact --> E[Either Module Type Works - Wire Contact to Match Module Common]
    C --> F[Module Common connected to 0 V]
    D --> G[Module Common connected to +24 V]
    E --> H[Confirm Common Polarity per Module Diagram]
```

| Module | Field Device Pairing | Common Terminal Connects To |
| --- | --- | --- |
| Sinking input | PNP sensor or switch tied to +24 V | 0 V (DC negative) |
| Sourcing input | NPN sensor or switch tied to 0 V | +24 V (DC positive) |
| Sourcing output | Load returned to 0 V | Output supply +24 V feeds the output |
| Sinking output | Load fed from +24 V | Module common to 0 V |

**Key Points**

- Many modules are bidirectional ("sink/source") and adapt to either sensor type depending on how the common is wired.
- [Unverified] Documentation conventions for "sinking" and "sourcing" are sometimes described from the perspective of the field device rather than the module in older or regional literature. Always check the wiring diagram supplied with the module.
- NPN/PNP naming applies to the sensor output transistor: PNP switches +V to the signal wire, NPN switches 0 V to the signal wire.

### Wiring Discrete Input Devices

#### General Input Wiring Procedure

1. Identify the module voltage type (24 V DC, 120 V AC, 230 V AC) and sink/source configuration.
2. Identify the field device type (dry contact, PNP, NPN, AC-rated).
3. Determine the common group the point belongs to.
4. Connect the supply, device, input terminal, and common in the correct loop.
5. Label wires and terminals per the drawing.
6. Verify voltage and polarity with a multimeter before energizing.
7. Test each input by actuating the device and observing the input status LED and the software bit.

#### Wiring a Dry Contact to a DC Sinking Input

```mermaid
flowchart LR
    P[+24 V DC] --> SW[Pushbutton NO Contact]
    SW --> IN[PLC Input Terminal X0]
    COM[PLC Input Common] --> N[0 V DC]
```

**Example**

- Device: Start pushbutton (NO).
- Module: 24 V DC sinking input.

Wiring:

1. Route +24 V DC to one terminal of the pushbutton.
2. Connect the other pushbutton terminal to the PLC input terminal.
3. Connect the input module common terminal to 0 V DC.

**Output**

When the pushbutton is pressed, current flows from +24 V through the switch into the input, through the optocoupler, and out through the common to 0 V. The input status LED lights and the input bit reads 1. When released, current stops and the bit reads 0.

#### Wiring a Dry Contact to a DC Sourcing Input

**Example**

- Device: Limit switch (NO).
- Module: 24 V DC sourcing input.

Wiring:

1. Connect the module common terminal to +24 V DC.
2. Connect the PLC input terminal to one side of the limit switch.
3. Connect the other side of the limit switch to 0 V DC.

**Output**

When the switch closes, current flows out of the common (+24 V), through the module input's optocoupler, through the switch, and to 0 V. The input turns ON.

#### Wiring a 3-Wire PNP Sensor to a Sinking Input

| Sensor Wire (typical IEC colour) | Function | Connection |
| --- | --- | --- |
| Brown | +V supply | +24 V DC |
| Blue | 0 V | 0 V DC |
| Black | Signal (PNP output) | PLC input terminal |

The module common connects to 0 V. When the sensor detects a target, it sources +24 V to the input.

#### Wiring a 3-Wire NPN Sensor to a Sourcing Input

| Sensor Wire (typical IEC colour) | Function | Connection |
| --- | --- | --- |
| Brown | +V supply | +24 V DC |
| Blue | 0 V | 0 V DC |
| Black | Signal (NPN output) | PLC input terminal |

The module common connects to +24 V. When the sensor detects a target, it pulls the input terminal to 0 V, allowing current to flow from the common through the input.

**Key Points**

- The sensor's brown/blue/black colouring follows the widely used IEC 60947-5-2 convention, though a sensor manual should always be verified. [Inference] Some manufacturers and older devices use different colours.
- A PNP sensor connected to a sourcing input (or an NPN sensor to a sinking input) will not work, and no current will flow in the intended loop.
- The sensor supply and the PLC input common must share a common reference (0 V), or the signal level may be undefined.

#### Wiring 2-Wire Proximity Sensors

Two-wire electronic sensors connect in series with the input, like a switch. They require a small residual (leakage) current to operate their internal circuit, even when OFF.

- The off-state leakage of the sensor may exceed the input's off-state current tolerance, causing the input to read ON continuously.
- A **bleeder resistor** in parallel with the input can shunt the leakage current.
- The sensor has a minimum load current requirement when ON, which the input must meet.

The bleeder resistor should keep the OFF-state input voltage below the module's off threshold:

$$R_{bleed} \le \frac{V_{off,max}}{I_{leak} - I_{in,off,max}}$$

where $V_{off,max}$ is the maximum voltage the input treats as OFF, $I_{leak}$ is the sensor's off-state current, and $I_{in,off,max}$ is the input's maximum tolerated OFF-state current. [Inference] This is a simplified estimate; check the sensor and module datasheets for recommended bleeder values and power ratings.

**Example**

A 2-wire sensor leaks 1.5 mA in the OFF state. The DC input treats any voltage below 5 V as OFF and draws negligible OFF-state current (assume $I_{in,off,max} = 0.2$ mA).

$$R_{bleed} \le \frac{5}{1.5 \times 10^{-3} - 0.2 \times 10^{-3}} = \frac{5}{1.3 \times 10^{-3}} \approx 3846 \ \Omega$$

**Output**

A bleeder resistor of approximately 3.3 k$\Omega$ (a standard value below the limit) keeps the OFF-state voltage under 5 V. Power dissipation when the sensor is ON must be checked:

$$P = \frac{V^2}{R} = \frac{24^2}{3300} \approx 0.17 \text{ W}$$

A 0.5 W resistor provides adequate margin.

#### Wiring AC Inputs

**Example**

- Device: Limit switch (NO) on a 120 V AC control circuit.
- Module: 120 V AC input.

Wiring:

1. Connect L1 (hot) to one terminal of the limit switch.
2. Connect the other switch terminal to the PLC input terminal.
3. Connect the module common to neutral (L2/N).

**Output**

Closing the switch applies 120 V AC across the input and common, and the input bit turns ON after the filter delay (commonly 10 to 25 ms). AC inputs are not polarity sensitive but are susceptible to induced voltage on long cable runs and to leakage from devices with snubbers or neon lamps.

**Key Points**

- Use the same phase (L1) source for all points sharing one AC common; mixing phases can cause incorrect readings or damage.
- Long parallel cable runs can couple AC capacitively; measure the voltage at the input with the device OFF to detect induced voltage.

#### Wiring Multiple Devices: Series and Parallel Contacts

Contacts can be combined before reaching the PLC to save inputs, but logic visibility is then reduced.

| Configuration | Logic | Notes |
| --- | --- | --- |
| Contacts in series | AND | All must be closed; diagnosing which one is open is difficult |
| Contacts in parallel | OR | Any one closes the circuit; identification of the actuated device is lost |
| Separate inputs per device | Individual status | Preferred for diagnostics and flexible programming |

**Key Points**

- Wire stop and safety-related conditions in series with hard-wired NC contacts so that a broken wire is a fail-safe stop.
- Where diagnostics matter, assign each device its own input rather than combining contacts.

### Wiring Discrete Output Devices

#### General Output Wiring Procedure

1. Confirm the module output type (relay, DC transistor, AC triac) and its per-point and per-group current limits.
2. Identify the load voltage, type (AC/DC), and current (including inrush).
3. Connect the load supply to the output common terminal (or supply terminal) as specified by the module.
4. Connect the load between the output terminal and the load return (0 V or neutral), following sinking or sourcing convention.
5. Install fuses and suppression devices as required.
6. Verify wiring and test with the output forced or driven from the program under safe conditions.

#### Wiring DC Sourcing Transistor Outputs

```mermaid
flowchart LR
    S[+24 V DC Output Supply] --> M[PLC Output Module Supply Terminal]
    M --> T[Output Transistor at Terminal Y0]
    T --> L[Load: Solenoid / Lamp / Relay Coil]
    L --> G[0 V DC]
```

**Example**

- Load: 24 V DC solenoid valve, 250 mA.
- Module: DC sourcing transistor output.

Wiring:

1. Connect +24 V DC to the output module supply terminal (and 0 V to the module's 0 V terminal).
2. Connect output terminal Y0 to one side of the solenoid coil.
3. Connect the other coil terminal to 0 V DC.
4. Install a flyback diode across the coil (cathode to the positive side of the coil).

**Output**

When the CPU turns Y0 ON, the transistor conducts, applying +24 V to the coil and energizing the valve. When Y0 turns OFF, the diode conducts the coil's collapsing-field current, limiting the voltage spike.

#### Wiring DC Sinking Transistor Outputs

**Example**

- Load: 24 V DC indicator lamp.
- Module: DC sinking transistor output.

Wiring:

1. Connect +24 V DC to one side of the lamp.
2. Connect the other side of the lamp to output terminal Y1.
3. Connect the module's output common terminal to 0 V DC.

**Output**

When the CPU turns Y1 ON, the transistor completes the path to 0 V and the lamp illuminates.

#### Wiring Relay Outputs

Relay outputs contain dry contacts that can switch AC or DC loads within rating limits.

```mermaid
flowchart LR
    LS[Load Supply: L1 or +24 V] --> C[Relay Output Common - COM]
    C --> K[Relay Contact NO]
    K --> Y[Output Terminal Y2]
    Y --> LD[Load]
    LD --> R[Load Return: N or 0 V]
```

**Example**

- Load: 230 V AC contactor coil, 100 mA.
- Module: Relay output.

Wiring:

1. Connect line (L) to the relay common terminal for that output group.
2. Connect the output terminal to one side of the contactor coil.
3. Connect the other coil terminal to neutral (N).
4. Install an RC snubber or MOV across the coil, and an appropriately rated fuse in the supply.

**Output**

When the CPU energizes the relay, the contact closes and 230 V AC reaches the coil. The dry contact isolates the load circuit from the PLC electronics, and points in different groups can use different voltages.

**Key Points**

- Respect both the **per-point** and **per-common** current limits; the common terminal carries the sum of all loads in that group.
- Inrush currents of lamps and contactor coils can be several times the steady-state current; check the contact rating for inrush as well as continuous current.
- Relay contact life is finite and depends on load type; use interposing relays to protect PLC contacts on frequently cycled or heavy loads.

#### Wiring AC Triac Outputs

**Example**

- Load: 120 V AC indicator lamp, 0.1 A.
- Module: AC triac output.

Wiring:

1. Connect L1 (hot) to the module's output common/supply terminal.
2. Connect the output terminal to one side of the lamp.
3. Connect the other lamp terminal to neutral (L2/N).

**Output**

When the CPU turns the output ON, the triac conducts during each half-cycle and the lamp illuminates.

**Key Points**

- Triac outputs switch AC loads only; they will not turn off with DC.
- Off-state leakage (commonly in the mA range) can cause small loads such as LED lamps or high-impedance relay coils to glow or remain partially energized. A bleeder resistor across the load usually corrects this.
- A minimum load current may be required for the triac to latch reliably.

### Using Interposing Relays and Contactors

When a load exceeds the PLC output rating, requires a different voltage, or needs enhanced isolation, an **interposing relay** is placed between the PLC output and the load.

```mermaid
flowchart LR
    PLC[PLC Transistor Output 24 V DC] --> COIL[Interposing Relay Coil]
    COIL -. magnetic coupling .-> CON[Relay Contact]
    SUP[Load Supply 230 V AC] --> CON
    CON --> LOAD[High-Current Load or Contactor Coil]
    LOAD --> N[Neutral]
```

Benefits:

- Handles higher currents and voltages than the PLC output.
- Adds galvanic isolation between the PLC and the load.
- Localizes the wear and failure to an inexpensive, replaceable relay rather than the PLC module.

**Key Points**

- The relay coil is itself an inductive load: fit a flyback diode (DC coil) or RC/MOV suppressor (AC coil) across it.
- Choose a relay whose coil current is within the PLC output's per-point rating.
- Sockets with indicator LEDs and test buttons simplify commissioning and troubleshooting.

### Protection and Suppression

#### Inductive Loads

When current through an inductor is interrupted, the resulting voltage spike is:

$$V = -L \frac{di}{dt}$$

which can reach hundreds of volts or more without suppression, damaging outputs, welding relay contacts, and injecting noise into nearby circuits.

| Load Type | Suppression Method | Placement |
| --- | --- | --- |
| DC coil (transistor or relay output) | Flyback diode | Across the coil, cathode to positive |
| DC coil requiring fast dropout | Diode plus Zener, or TVS diode | Across the coil |
| AC coil | RC snubber or MOV | Across the coil (preferred) |
| Relay contact switching inductive load | RC network or MOV | Across the load or contact |

**Key Points**

- Install suppression as close as possible to the load, not at the PLC terminals.
- A diode installed with reversed polarity creates a short circuit when the output turns ON; verify orientation.
- A flyback diode slows dropout of DC relays and solenoids; where speed matters, use a diode-plus-Zener combination.

#### Fusing and Overcurrent Protection

- Fuse each output common or group per manufacturer recommendations, sized to protect wiring and the module.
- Use appropriately rated fuses (fast-acting for transistor outputs, time-delay where inrush is expected).
- Provide dedicated protection for the 24 V DC supply feeding sensors and outputs.

#### Isolation

- Use optical or relay isolation to separate field circuits from the PLC backplane.
- Group I/O so that different voltage domains or noisy loads are on separate commons.
- Consider signal isolators or interposing relays when connecting to equipment of unknown ground reference.

### Common Wiring and Power Distribution

- **Input common and sensor supply:** Keep the sensor 0 V and the input common at the same reference for DC sinking configurations.
- **Separate supplies:** Where practical, use separate power supplies (or separately fused branches) for inputs, outputs, and the PLC CPU so that a short in the output circuit does not remove input readings or CPU power.
- **Load supply for outputs:** Many DC output modules require an external field supply; the PLC internal supply generally powers only the logic side.
- **Grouped commons:** Never mix voltage types (24 V DC and 120 V AC) on the same common group.

| Consideration | Recommendation |
| --- | --- |
| Supply sizing | Sum sensor and load currents plus 20 to 25% margin |
| Distribution | Use terminal blocks with jumper bars for +24 V and 0 V rails |
| Return paths | Provide a dedicated return for each supply; avoid sharing high-current returns with sensitive signals |
| Earth/PE | Connect the 0 V rail to protective earth per the design and local code (grounded or floating DC systems differ) |

### Fail-Safe Wiring Practices

Wiring choices determine how the system behaves when a wire breaks, a contact fails, or power is lost.

- **Stop and emergency functions:** Wire with **normally closed (NC)** contacts so that an open circuit (broken wire, loose terminal, or device actuation) is read as a stop condition.
- **Start functions:** Wire with NO contacts; a broken wire results in no start command, which is a safe failure.
- **Limit and overtravel switches:** Use NC contacts in series where an open circuit should halt motion.
- **Dual-channel safety inputs:** For emergency stops and safety gates, use safety-rated devices and safety relays or safety PLC inputs, not standard discrete inputs.
- **Output fail states:** Configure CPU fault behavior (outputs off, hold last state, or defined state) deliberately, and consider the mechanical consequence.
- **Hardwired safety chain:** Critical stop functions are commonly hardwired in series with contactor coils independent of the PLC program.

**Key Points**

- A standard PLC input and program alone are generally not sufficient for safety functions; safety-rated components and circuits conforming to relevant standards (for example IEC 61508, ISO 13849, IEC 62061) are required. Applicable requirements depend on the risk assessment and jurisdiction.
- Do not use PLC outputs alone to isolate energy for maintenance; use approved lockout/tagout (LOTO) and proper disconnects.

### Cable Selection, Routing, and Shielding

| Practice | Rationale |
| --- | --- |
| Use appropriately sized conductors (commonly 0.5 to 1.5 mm² / 22 to 16 AWG for signal wiring; larger for loads) | Meets current and voltage-drop requirements |
| Separate power and signal wiring in different ducts or maintain spacing | Reduces capacitive and inductive coupling |
| Cross AC power and DC signal cables at 90 degrees where they must intersect | Minimizes coupling |
| Use shielded twisted pair for long runs or noisy environments | Improves noise immunity |
| Ground shields at one end (typically the panel end) unless the design dictates otherwise | Avoids ground loops |
| Use ferrules on stranded wire and torque terminals to specification | Ensures reliable connections |
| Keep wires away from VFD output cables and high-voltage lines | VFD output is a strong noise source |

**Voltage drop** in long cable runs can reduce the voltage at the load or sensor:

$$V_{drop} = I \cdot R_{cable} = I \cdot \rho \frac{2L}{A}$$

where $\rho$ is the conductor resistivity (approximately $1.72 \times 10^{-8}\ \Omega\cdot$m for copper), $L$ is the one-way length, $A$ is the conductor cross-sectional area, and the factor of 2 accounts for the supply and return conductors.

**Example**

A 24 V DC solenoid draws 0.5 A through 50 m (one-way) of 0.75 mm² copper cable.

$$R_{cable} = 1.72 \times 10^{-8} \cdot \frac{2 \times 50}{0.75 \times 10^{-6}} \approx 2.29 \ \Omega$$



$$V_{drop} = 0.5 \times 2.29 \approx 1.15 \text{ V}$$

**Output**

The solenoid receives about 22.85 V, roughly a 4.8% drop from 24 V. This is generally acceptable, but for loads with tight voltage tolerances a larger conductor should be used.

### Wire Identification and Documentation

Clear documentation prevents wiring errors and speeds up troubleshooting.

- Label each wire at both ends with a unique identifier matching the drawing.
- Use consistent I/O address labels that match the PLC program and the schematic.
- Maintain an **I/O list** (or I/O schedule) with address, description, device type, voltage, cable number, terminal, and location.
- Provide loop/wiring diagrams showing sink/source configuration, commons, fuses, and suppression.
- Use consistent colour coding per the applicable standard and local practice, for example:

| Colour (typical, region and standard dependent) | Typical Use |
| --- | --- |
| Red | AC control power |
| Blue | DC control power (+) or DC signals |
| White / Light blue | AC neutral / DC neutral or 0 V |
| Green or Green/Yellow | Protective earth |
| Orange | Foreign or externally supplied voltage |

[Inference] Wire colour conventions differ between standards (NEC/NFPA 79, IEC 60204-1) and between organizations; the project or plant standard governs.

**Example I/O list excerpt**

| Address | Tag | Device | Type | Voltage | Terminal | Wire No. |
| --- | --- | --- | --- | --- | --- | --- |
| %I0.0 | Start_PB | Start pushbutton | NO dry contact | 24 V DC | X1:1 | 101 |
| %I0.1 | Stop_PB | Stop pushbutton | NC dry contact | 24 V DC | X1:2 | 102 |
| %I0.2 | Prox_Part | Part-present sensor | PNP 3-wire | 24 V DC | X1:3 | 103 |
| %Q0.0 | Motor_KM1 | Contactor coil (via IR1) | Relay output | 24 V DC coil | X2:1 | 201 |
| %Q0.1 | Lamp_Run | Run lamp | Transistor output | 24 V DC | X2:2 | 202 |

### Complete Example: Motor Start/Stop Circuit

**Example**

A motor is controlled by a PLC using a start pushbutton, a stop pushbutton, a thermal overload contact, and a contactor. The contactor has a 24 V DC coil switched by an interposing relay driven from a PLC transistor output. A run lamp indicates motor status.

Inputs (24 V DC sinking module):

- Start pushbutton (NO) to input 0
- Stop pushbutton (NC) to input 1 (fail-safe)
- Overload auxiliary contact (NC) to input 2 (fail-safe)

Outputs (24 V DC sourcing transistor module):

- Output 0 to interposing relay IR1 coil (with flyback diode)
- Output 1 to run lamp

Program logic (Structured Text):



```
Motor_Cmd := (Start_PB OR Motor_Cmd) AND Stop_PB_OK AND Overload_OK;
```

Here `Stop_PB_OK` is the input state of an NC stop pushbutton wired so that the bit is TRUE when the circuit is intact (not pressed), and `Overload_OK` is TRUE when the overload contact is closed (no trip).

```mermaid
flowchart TD
    subgraph INPUTS[24 V DC Sinking Inputs]
        A1[+24 V] --> SB1[Start PB NO] --> I0[Input 0]
        A2[+24 V] --> SB2[Stop PB NC] --> I1[Input 1]
        A3[+24 V] --> OL[Overload NC] --> I2[Input 2]
        IC[Input Common] --> Z1[0 V]
    end
    subgraph OUTPUTS[24 V DC Sourcing Outputs]
        Q0[Output 0] --> IR1[Interposing Relay IR1 Coil + Diode] --> Z2[0 V]
        Q1[Output 1] --> LMP[Run Lamp] --> Z3[0 V]
    end
    IR1 -. contact .-> KM[Contactor KM1 Coil at 230 V AC]
```

**Output**

| Condition | Input 0 (Start) | Input 1 (Stop, NC) | Input 2 (OL, NC) | Motor_Cmd | Output 0 | Output 1 |
| --- | --- | --- | --- | --- | --- | --- |
| Idle, healthy | 0 | 1 | 1 | 0 | OFF | OFF |
| Start pressed | 1 | 1 | 1 | 1 | ON | ON |
| Released (sealed in) | 0 | 1 | 1 | 1 | ON | ON |
| Stop pressed | 0 | 0 | 1 | 0 | OFF | OFF |
| Overload trips | 0 | 1 | 0 | 0 | OFF | OFF |
| Stop wire breaks | 0 | 0 | 1 | 0 | OFF | OFF (fail-safe) |

The broken-wire condition for the stop circuit reads as a stop, demonstrating fail-safe design.

### Testing and Commissioning

1. **Visual inspection:** Compare wiring to drawings, check terminal tightness, verify labels and wire routing.
2. **De-energized checks:** Continuity test, insulation resistance test where appropriate, and short-circuit checks between supply and return.
3. **Supply verification:** Measure supply voltages and polarity at distribution points before connecting modules.
4. **Input testing:** Actuate each device manually and confirm the input LED, software bit, and description all correspond.
5. **Output testing:** With loads safely disabled or mechanically safe, force each output (using the programming software's forcing or test function) and confirm the correct load responds.
6. **Suppression check:** Confirm diode polarity and snubber installation on every inductive load.
7. **Fault simulation:** Verify fail-safe behavior by disconnecting stop and limit circuits and by simulating sensor loss where safe to do so.
8. **Documentation update:** Redline the drawings and update the I/O list with as-built information.

**Key Points**

- Follow lockout/tagout procedures and use appropriate personal protective equipment when working on energized panels.
- Use forcing with caution: forced I/O overrides program logic and can create hazardous conditions if used carelessly. Remove forces after testing.
- Record measured values (voltages, currents) during commissioning for future baseline comparison.

### Troubleshooting Discrete I/O Wiring

| Symptom | Likely Cause | Diagnostic Action |
| --- | --- | --- |
| Input never turns ON | Wrong sink/source pairing, missing common, no sensor power, open wire | Measure voltage at the input terminal and common; check sensor LED and supply |
| Input always ON | Short to +V, 2-wire sensor leakage, induced AC voltage, wrong NC/NO | Disconnect the field wire and measure; add a bleeder resistor if leakage |
| Input flickers | Loose terminal, noise, failing sensor, insufficient filter time | Check terminals, shielding, and input filter settings |
| Output LED ON but load not energized | Blown fuse, open load, missing load supply, wrong common connection | Measure voltage at the load; check fuse and common |
| Output LED OFF but load energized | Failed (shorted) transistor or triac, welded relay contact, leakage on load, backfeed | Disconnect the load and measure at the terminal |
| Load glows or buzzes when OFF | Triac or transistor leakage | Add a bleeder resistor or replace the load with a low-leakage type |
| Output module failure recurring | Missing suppression, overcurrent, incorrect load type | Add suppression, verify load current and type |
| Whole group not working | Blown common fuse, missing group supply | Check group fuse and supply voltage |
| Erratic operation near motors/drives | Electrical noise, poor grounding | Improve shielding, separate cable routes, add filters |
| Relay chattering | Insufficient coil voltage, low supply, contact bounce | Check supply voltage under load, verify coil rating |

### Common Mistakes to Avoid

- Connecting a PNP sensor to a sourcing input (or an NPN sensor to a sinking input).
- Forgetting the input common connection.
- Using a DC transistor output to switch an AC load, or a triac output to switch a DC load.
- Omitting flyback diodes or snubbers on inductive loads.
- Exceeding common-group current limits by summing multiple heavy loads on one terminal.
- Installing a diode with reversed polarity.
- Mixing voltage domains within a single common group.
- Wiring stop circuits with NO contacts so that a broken wire is not detected.
- Ignoring leakage current with 2-wire sensors and triac outputs.
- Poor or missing labelling and outdated drawings.

**Conclusion**

Wiring discrete input and output devices correctly requires matching the field device type, the module type, and the electrical convention (sinking or sourcing, AC or DC) into a complete, protected, and well-documented circuit. Sound practice combines correct topology with suppression of inductive loads, appropriate fusing, careful management of leakage and voltage drop, disciplined cable routing and shielding, and fail-safe design for stop and safety-related functions. Systematic testing and clear documentation make the installation reliable and maintainable. Because terminal designations, ratings, and conventions vary by manufacturer and standard, the specific module manual, device datasheet, and applicable electrical codes are always the authoritative references.

**Related Topics**

- Sinking and sourcing wiring in depth
- AC versus DC input and output circuits
- Analog input and output wiring (voltage and current loops)
- Interposing relays, contactors, and motor starter wiring
- Surge suppression techniques (diodes, RC snubbers, MOVs, TVS)
- Grounding, shielding, and EMC practices for control panels
- 24 V DC power supply selection and distribution
- Safety circuits, emergency stops, and safety relays
- Reading and creating electrical schematics and I/O lists
- Panel layout, terminal blocks, and cable management