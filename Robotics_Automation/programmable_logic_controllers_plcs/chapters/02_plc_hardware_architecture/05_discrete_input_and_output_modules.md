## Discrete Input and Output Modules


### Overview

**Discrete (digital) I/O modules** are the interface between a PLC's low-voltage logic and the two-state (ON/OFF) devices found in the field. **Input modules** condition, isolate, and convert field signals such as pushbuttons, limit switches, proximity sensors, and contactor auxiliary contacts into logic levels the CPU can read. **Output modules** take the CPU's logic-level commands and switch field loads such as pilot lights, solenoid valves, contactor coils, and interposing relays.

A discrete signal has only two meaningful states: **ON (true, 1)** and **OFF (false, 0)**. Everything a discrete module does exists to make that binary interpretation reliable in an electrically hostile environment: rejecting noise, tolerating wiring faults, isolating the CPU from field voltages, and indicating status to the maintenance technician.

**Key Points**

- Discrete modules perform **signal conditioning, level translation, isolation, and status indication**.
- Module selection depends on **voltage type (AC/DC), sourcing or sinking polarity, output switching technology, current rating, point density, and isolation grouping**.
- Most field wiring problems on a PLC panel trace to a mismatch between the module type and the field device type, so understanding these categories matters.

---

### Discrete I/O in the Signal Path

```mermaid
flowchart LR
    subgraph Field["Field Devices"]
        FI[Pushbutton / Sensor / Switch]
        FO[Solenoid / Contactor / Lamp]
    end
    subgraph InMod["Input Module"]
        IC[Input Conditioning: resistor divider, filter, threshold detect]
        II[Isolation: optocoupler]
    end
    subgraph OutMod["Output Module"]
        OI[Isolation: optocoupler]
        OS[Switching Element: relay / transistor / triac]
    end
    subgraph Rack["Backplane and CPU"]
        BP[Backplane Interface]
        CPU[CPU Input / Output Image Tables]
    end
    FI --> IC --> II --> BP --> CPU
    CPU --> BP --> OI --> OS --> FO
```

Data does not flow directly from field to program. During each scan the CPU reads all inputs into an **input image table** and writes an **output image table** to the output modules, as covered in the scan cycle. Updates may also occur asynchronously through immediate I/O instructions, which is platform-specific.

---

### Discrete Input Modules

**Internal functional blocks**

| Block | Function |
| --- | --- |
| Input terminals / connector | Field wiring termination, often with removable terminal blocks |
| Surge and reverse-polarity protection | Limits transients and protects against miswiring (design-dependent) |
| Current-limiting and divider network | Sets the current drawn from the field device and the threshold voltage |
| Filter | Rejects contact bounce and noise, with a configurable or fixed filter time |
| Threshold detector | Decides ON vs. OFF according to the voltage/current thresholds |
| Optical isolation | Separates field circuits from backplane logic |
| Status indicator (LED) | Shows the state of each point |
| Backplane interface | Transfers data to the CPU |

**Input voltage types**

| Type | Typical ratings | Typical use |
| --- | --- | --- |
| DC input | 24 VDC most common; also 5 VDC (TTL-level), 12 VDC, 48 VDC, 125 VDC | Sensors, control panel devices |
| AC input | 120 VAC, 230 VAC | Legacy control circuits, devices switching mains-level signals |
| AC/DC universal input | Accepts both within a wide range | Flexibility in mixed installations |

**Sinking and sourcing (input polarity)**

The terms describe the direction of conventional current relative to the module input terminal.

- A **sinking input** module provides a path to the common (0 V) side, so current flows **into** the input terminal. The field device **sources** current, meaning it connects the input to the positive supply. PNP-type sensors pair with sinking inputs.
- A **sourcing input** module provides current **out of** the input terminal, so the field device **sinks** current by connecting the input to 0 V. NPN-type sensors pair with sourcing inputs.

```mermaid
flowchart LR
    subgraph SinkIn["Sinking Input Module + PNP Sensor"]
        P24[+24 V] --> PS[PNP Sensor Output switches to +24 V]
        PS --> PIN[Input Terminal]
        PIN --> PC[Module Common tied to 0 V]
    end
    subgraph SourceIn["Sourcing Input Module + NPN Sensor"]
        SC[Module Common tied to +24 V] --> SIN[Input Terminal]
        SIN --> NS[NPN Sensor Output switches to 0 V]
        NS --> N0[0 V]
    end
```

Many DC input modules accept either polarity depending on how the common is wired (**bidirectional** or "sink/source selectable" inputs). Confirm in the datasheet, since the definitions and terminology are frequently confused.

**Input electrical characteristics**

| Parameter | Meaning |
| --- | --- |
| ON-state voltage (threshold) | Minimum voltage that reliably registers as ON, for example 15 VDC on a 24 VDC module (typical, vendor-specific) |
| OFF-state voltage | Maximum voltage that reliably registers as OFF, for example 5 VDC (typical, vendor-specific) |
| Transition region | Undefined zone between the OFF and ON thresholds; states are unreliable here |
| ON-state current | Current drawn by the input when ON (typically a few mA on a 24 VDC module) |
| OFF-state (leakage) current | Maximum leakage current that still reads OFF |
| Input impedance | Equivalent resistance seen by the field device |
| Filter time (input delay) | Time an input must persist before it is accepted (often adjustable from sub-millisecond to tens of milliseconds) |

**Leakage current and false ON conditions**

Two-wire electronic sensors (proximity switches, solid-state contacts) need a small residual current to power their own electronics, and some field devices carry snubber networks that leak current even when OFF. If this leakage exceeds the module's maximum OFF-state current, the input may read ON even though the device is OFF.

A **bleeder (shunt) resistor** placed across the input can divert leakage current. Its value follows from the desired voltage across the input when the device is OFF:

$$R_{bleeder} \leq \frac{V_{OFF,max}}{I_{leak} - I_{OFF,max}}$$

where $V_{OFF,max}$ is the highest voltage the module treats as OFF, $I_{leak}$ is the device's leakage current, and $I_{OFF,max}$ is the module's guaranteed OFF-state current. The bleeder must also dissipate its power within its rating, so check:

$$P_{bleeder} = \frac{V_{supply}^2}{R_{bleeder}}$$

**Example: Bleeder resistor sizing**

A 24 VDC input module registers OFF below 5 V, and its input draws up to 1.5 mA in the OFF region. A two-wire proximity sensor leaks 3 mA when OFF.

$$R_{bleeder} \leq \frac{5\ \text{V}}{3\ \text{mA} - 1.5\ \text{mA}} = \frac{5}{0.0015} \approx 3.33\ \text{k}\Omega$$

A standard value below this, such as 2.7 kΩ, is chosen. Power when the sensor is ON and the full 24 V is across the resistor:

$$P_{bleeder} = \frac{24^2}{2700} \approx 0.213\ \text{W}$$

so a 0.5 W (or higher) resistor gives margin. The numbers above are illustrative, so use the actual datasheet values. When the sensor is ON, the added load also raises the current the sensor must supply, so confirm the sensor rating is sufficient.

**Input filtering and speed**

- **Filter time** trades noise immunity against response speed. A longer filter rejects contact bounce and electrical noise but delays detection of short pulses.
- Standard discrete inputs are limited by the **PLC scan time** plus **filter delay**, so pulses shorter than the combined response can be missed.
- For fast signals (encoders, high-speed pulses), use **high-speed counter modules** or dedicated onboard high-speed inputs, not standard discrete inputs.

---

### Discrete Output Modules

**Internal functional blocks**

| Block | Function |
| --- | --- |
| Backplane interface | Receives output states from the CPU |
| Optical isolation | Separates logic from field circuits |
| Output driver / switching element | Relay contact, transistor, or triac |
| Protection | Fuse (per point or per group), snubber, clamp, or electronic short-circuit protection (design-dependent) |
| Terminals | Field connections, often grouped with shared commons |
| Status indicator (LED) | Shows the commanded state of each point (on many designs the LED reflects the command signal, not the actual field-side output) |

**Output switching technologies**

| Technology | Load type | Advantages | Limitations |
| --- | --- | --- | --- |
| **Relay** | AC or DC | Handles both AC and DC, mixed voltages per point (isolated contacts), tolerates moderate overloads, low leakage when open | Limited contact life (mechanical wear and arcing), slow switching (milliseconds), not suited to high switching frequency, contact bounce |
| **Transistor (DC, sourcing or sinking)** | DC only | Fast switching, very long life (no moving parts), suited to high cycle rates and PWM-like applications | Lower current per point, sensitive to overcurrent and inductive kickback without protection, DC loads only |
| **Triac (AC)** | AC only | No moving parts, silent, suited to frequent AC switching | Has an OFF-state leakage current, needs a minimum load current to latch, susceptible to false triggering from voltage transients (dv/dt) without a snubber, AC only |

**Sinking and sourcing outputs (DC transistor)**

- A **sourcing output** connects the load to the **positive** supply when ON. The module supplies current to the load, and the load is connected between the output terminal and 0 V. This corresponds to PNP-type switching and is common in many regions.
- A **sinking output** connects the load to **0 V** when ON. The load is connected between +V and the output terminal, and the module sinks the current. This corresponds to NPN-type switching.

```mermaid
flowchart LR
    subgraph SourceOut["Sourcing Output (PNP)"]
        SP[+V] --> SQ[Output transistor to +V] --> SL[Load] --> S0[0 V]
    end
    subgraph SinkOut["Sinking Output (NPN)"]
        NP[+V] --> NL[Load] --> NQ[Output transistor to 0 V] --> N0[0 V]
    end
```

The output type must match the load wiring and any downstream device. Feeding a sinking output into an input that expects a sourcing signal, for example, produces a non-working circuit.

**Output electrical characteristics**

| Parameter | Meaning |
| --- | --- |
| Rated voltage range | Operating voltage window for the load supply |
| Current per point | Maximum continuous current for one output |
| Current per common (group) | Maximum total for all outputs sharing one common terminal, usually less than the sum of point ratings |
| Current per module | Maximum total for the entire module |
| Inrush / surge current rating | Short-duration capability for lamp or inductive loads, and the allowed duty cycle |
| OFF-state leakage | Residual current through an OFF output (significant for triac and some transistor outputs) |
| ON-state voltage drop | Voltage lost across the switching element |
| Switching time | Turn-on and turn-off delay |
| Short-circuit and overload protection | Fuse, current limiting, or thermal shutdown, depending on model |

**Derating**

Point, group, and module current ratings often fall as **ambient temperature** rises, following the datasheet's derating curve, and total load current must respect group and module limits even when every point is within its own rating.

$$I_{group,actual} = \sum_{k \in group} I_{load,k} \leq I_{group,rated}$$

**Example: Output group check**

A 16-point relay module is split into two groups of eight points. Each point is rated 2 A, but each group is rated 8 A. If all eight points in one group drive 2 A loads:

$$I_{group,actual} = 8 \times 2\ \text{A} = 16\ \text{A} > 8\ \text{A}$$

This exceeds the group rating, so only some of the loads can run at once, or the loads must be moved to a lower-current arrangement, split across groups, or driven through interposing relays. The values are illustrative, so use the real datasheet.

---

### Driving Inductive and Special Loads

**Inductive loads (relay coils, solenoids, contactor coils)**

When current through an inductor is interrupted, the collapsing magnetic field produces a voltage spike that can damage the output element and inject noise into the control system. Protect with a suppression device across the load, chosen for the supply type:

| Supply | Common suppression | Note |
| --- | --- | --- |
| DC coil | **Flyback (freewheel) diode** across the coil, cathode to the positive side | Simple and effective, but it slows the release of relays and valves |
| DC coil (faster release) | Diode plus series Zener, or a **TVS** diode | Faster de-energization at the cost of a higher clamp voltage |
| AC coil | **RC snubber** or **MOV (varistor)** across the coil | Sized to the coil's current and voltage |

Some output modules include internal clamping, but external suppression at the load is still commonly recommended, especially for relay outputs feeding large inductive loads.

**Lamp loads**

Incandescent lamps draw a much higher **inrush current** when cold. Check the module's inrush rating. LED lamps behave differently, and some LED lamp drivers present capacitive inrush or low-current leakage effects that matter for triac outputs.

**Capacitive loads and power supplies**

Capacitive inputs (switching power supplies, LED drivers) can produce high inrush that welds relay contacts or stresses transistors. Verify the output's rated inrush and consider a soft-start element or an interposing device.

**Interposing relays**

When the load exceeds the module rating, needs a different voltage, or requires isolation, use an **interposing relay** (or solid-state relay) driven by the PLC output. The PLC output drives only the small coil, and the interposing device switches the heavier load.

**Motors and contactors**

PLC outputs should typically drive the **contactor coil** rather than the motor directly, and the contactor handles the motor current, with the appropriate overload protection in the motor circuit.

---

### Isolation and Grouping

**Optical isolation**

Most modules separate field-side circuits from the backplane using optocouplers (or other isolation techniques such as capacitive or magnetic couplers). Isolation blocks ground loops and protects the CPU from field faults, up to the isolation voltage stated in the datasheet.

**Common grouping (point arrangement)**

| Arrangement | Description | Effect |
| --- | --- | --- |
| **Common-per-module (all points share one common)** | Single return for all points | Simplest, but every point must use the same voltage and polarity |
| **Grouped commons** | Points split into several groups, each with its own common | Different groups can use different supply voltages or be supplied from separate sources |
| **Individually isolated points** | Each point has isolated terminals | Maximum flexibility (typical for relay outputs), with higher cost and terminal count |

**Wiring consequences**

- All points within one group typically must share the same **voltage and polarity** (and, for AC, often the same phase or supply).
- A missing or lost common connection can leave points unpowered even though their signal wires are intact. Check commons early when troubleshooting.

---

### Point Density, Form, and Terminations

| Density | Typical use | Consideration |
| --- | --- | --- |
| Low (4–8 points) | Mixed systems, remote nodes, high-current points | Higher cost per point, lower heat per module |
| Medium (16 points) | General-purpose panels | Balanced cost and size |
| High (32 or 64 points) | Large I/O counts in limited space | Cooler-running designs required, higher per-module wiring burden, often used with front connectors and prewired cables or terminal interfaces |

**Termination styles**

- **Removable terminal blocks:** module replacement without rewiring.
- **Fixed terminals:** compact and cheaper, but replacement means unwiring.
- **Front connectors with prewired cables or breakout terminal interfaces:** speed installation for high-density modules and reduce wiring errors.
- **Field-mounted or remote I/O blocks:** modules placed near devices to shorten wiring runs.

---

### Diagnostics and Protection Features

Depending on the product family, discrete modules may offer:

- Per-point **status LEDs** and a module status LED.
- **Diagnostic modules** with wire-break detection, short-circuit detection, and field power loss detection.
- **Electronic fusing** and automatic reset on overload.
- **Fault reporting** to the CPU through diagnostic bits or messages.
- **Configurable behavior on fault or stop** (see below).
- **Timestamp or sequence-of-events (SOE)** functions on specialized input modules for fast event recording.
- **Pulse-catch (latching) input** features that capture short pulses shorter than the scan.

Diagnostic coverage and data format vary widely across vendors, so check the platform documentation.

**Output behavior when the CPU stops or faults**

Output modules can often be configured to:

| Option | Behavior |
| --- | --- |
| Turn OFF | All outputs de-energize |
| Hold last state | Outputs remain in their most recent state |
| Go to a defined state | Each point set to a predetermined ON or OFF state |

The safe choice depends on the process. This is a functional-safety-relevant decision. Standard discrete modules are not a substitute for **safety-rated** modules or a safety relay in circuits that protect personnel, where dedicated safety hardware is required.

---

### Selection Procedure

**Selecting input modules**

1. **Identify the device type:** dry contact, PNP or NPN sensor, two-wire electronic sensor, or AC-powered device.
2. **Choose voltage and polarity:** match the module type (sinking or sourcing) to the sensor polarity, and the module voltage to the supply.
3. **Check leakage current:** two-wire devices and snubbed contacts may need a bleeder resistor or a different module.
4. **Confirm filter and speed needs:** use standard inputs for ordinary signals and high-speed or interrupt inputs for fast signals.
5. **Plan grouping:** arrange points so that devices sharing a group also share supply and polarity.
6. **Add spare points:** many designs reserve around 10 to 20% spare capacity (a design-policy choice, not a standard).

**Selecting output modules**

1. **Identify the load type:** resistive, inductive, lamp, capacitive, or motor contactor, along with its voltage and current, and its inrush.
2. **Choose the switching technology:**
   - Relay for mixed AC/DC, occasional switching, and moderate loads.
   - Transistor for DC loads and fast or frequent switching.
   - Triac for AC loads with frequent switching, keeping leakage and minimum load in mind.
3. **Verify point, group, and module current ratings** against the actual load currents, including derating for temperature.
4. **Check inrush** against the module's surge rating and duty limits.
5. **Plan suppression** for inductive loads.
6. **Consider interposing devices** when loads exceed ratings or need isolation or a different voltage.
7. **Define safe-state behavior** on CPU stop or fault.
8. **Estimate switching frequency** and compare it with relay life, since mechanical relay life is finite.

**Relay life estimation**

Relay datasheets state mechanical life (operations with no load) and a much lower electrical life (operations at rated load). A rough planning estimate of service life in years is:

$$T_{life} = \frac{N_{electrical}}{n_{ops/day} \times 365}$$

**Example:** with an electrical life of 100,000 operations and a load switched 2,000 times per day:

$$T_{life} = \frac{100{,}000}{2{,}000 \times 365} \approx 0.137\ \text{years} \approx 50\ \text{days}$$

Such a load should not be switched directly by a relay output. Use a transistor or triac output, or a solid-state relay. The figures are illustrative, so use actual datasheet life curves for the load type and current.

---

### Wiring Examples

**Example 1: PNP proximity sensor to a sinking DC input**

1. Connect the sensor supply pins to +24 V and 0 V.
2. Connect the sensor signal (output) wire to the input terminal.
3. Tie the module's common terminal to 0 V.
4. When the sensor detects a target, its output switches to +24 V, which drives current into the input and reads ON.

**Example 2: Pushbutton (dry contact) to a DC input**

1. Wire one side of the contact to +24 V (for a sinking input).
2. Wire the other side to the input terminal.
3. Tie the module common to 0 V.
4. Closing the contact applies +24 V to the input.

**Example 3: Sourcing DC output driving a solenoid valve**

1. Connect the output terminal to one side of the solenoid coil.
2. Connect the other side of the coil to 0 V.
3. Place a flyback diode across the coil (cathode toward the positive side, which is the output-terminal side).
4. Supply the module's output power terminal with 24 VDC.
5. When the program energizes the output, the module connects the coil to +24 V.

**Example 4: Relay output driving an AC contactor coil**

1. Connect one supply leg (hot) to the relay output common.
2. Connect the relay output terminal to one side of the contactor coil.
3. Connect the coil's other side to the neutral.
4. Fit an RC snubber or varistor across the coil.
5. Protect the circuit with a fuse or breaker sized for the coil and the relay contact rating.

---

### Programming Considerations

- **I/O addressing:** each point maps to a bit in the input or output image table. The addressing format depends on the platform (for example rack/slot/bit or tag-based names).
- **Debounce and latching:** software debounce or pulse-catch functions can supplement hardware filtering.
- **Forcing:** many platforms allow forcing an I/O bit for testing. Forcing bypasses normal logic, can create unsafe conditions, and should be used with strict procedure and removed after testing.
- **Output overwrite:** driving the same output coil from several places in the program leads to unpredictable results, since the last write in the scan wins.
- **Fault handling:** read diagnostic bits from modules that provide them, and raise alarms in the program.

---

### Troubleshooting

| Symptom | Possible causes | Checks |
| --- | --- | --- |
| Input never turns ON | Sinking/sourcing mismatch, missing common, no field power, sensor fault, wiring break | Verify polarity and common, measure voltage at the terminal, check sensor LED |
| Input stuck ON | Leakage current, shorted wiring, sensor fault, forced bit | Measure OFF-state voltage, add a bleeder if needed, check forces |
| Input flickers | Contact bounce, noise, marginal voltage, loose terminal | Increase filter time, inspect wiring and shielding, check supply |
| Output LED on but load off | Blown fuse, open load, missing load supply, failed relay contact or transistor, wiring error | Measure the voltage at the output terminal and at the load, check the fuse and common |
| Output LED off but load on | Leakage through triac or transistor, external back-feed, forced output | Measure the load voltage, check for leakage, and review the program and forces |
| Load stays energized after the command drops | Welded relay contact, or shorted transistor or triac | Replace the output element or module, and investigate the load cause (inrush, missing suppression) |
| Module points fail repeatedly | Overcurrent, inductive kickback without suppression, or an exceeded group rating | Check suppression, current, and group ratings |
| Whole group unresponsive | Missing common or blown group fuse | Check the common and its supply |
| Random input triggering | Electrical noise, poor grounding, or unshielded long cables | Improve routing, add shielding, and separate from power wiring |

Failure modes and diagnostic behavior differ by module and vendor, so consult the specific datasheet and manual.

---

### Design Best Practices

- Keep **field wiring separate** from high-power and noisy conductors, and cross them at right angles where they must meet.
- Use **shielded cable** for long runs or noisy environments, grounding the shield according to the manufacturer's and standard practice.
- Group I/O by **voltage, polarity, and function** so the module commons align with the supplies.
- Protect outputs with **fuses sized to the module's ratings**, and use per-group fusing where the module lacks internal protection.
- Provide **suppression** on every inductive load, placed close to the load.
- Label every point with its **address, tag, and device** for maintainability.
- Reserve **spare points and spare modules** in the design.
- Choose **safe default states** on stop or fault, and use dedicated safety hardware wherever personnel protection is involved.
- Document **wiring polarity and grouping** clearly in the schematics.

---

### Conclusion

Discrete input and output modules convert the binary language of field devices into the logic levels of the PLC and back. Successful use depends on matching module voltage, polarity, and switching technology to the connected devices, respecting point, group, and module current limits, managing leakage and inductive effects, and planning for isolation, diagnostics, and safe failure behavior. Careful selection and wiring at this interface prevents the majority of intermittent and hard-to-diagnose faults in a PLC installation.

**Related Topics**

- Analog input and output modules
- Sinking and sourcing wiring conventions
- Sensor types and output configurations (NPN, PNP, two-wire)
- Interposing relays and solid-state relays
- Surge and inductive load suppression
- High-speed counter and pulse modules
- Safety-rated I/O and safety relay integration
- Remote and distributed I/O
- Grounding, shielding, and noise immunity
- PLC scan cycle and I/O image tables