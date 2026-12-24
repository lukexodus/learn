## Discrete I/O Signaling (PNP and NPN)


### Overview

**Discrete I/O** (also called digital or binary I/O) carries two-state information between field devices and a controller: a sensor reports ON or OFF, and a controller commands an actuator ON or OFF. Typical field devices include proximity sensors, photoelectric sensors, limit switches, pushbuttons, solenoid valves, contactor coils, relays, and indicator lamps. The dominant industrial voltage level is 24 VDC.

Solid-state field devices with a transistor output come in two polarities:

- **PNP** (sourcing, "positive switching"): the output transistor connects the load or input to the positive supply (+24 V) when active. Current flows out of the device into the load.
- **NPN** (sinking, "negative switching"): the output transistor connects the load or input to the 0 V common when active. Current flows into the device from the load.

The polarity must be matched to the controller's input or output module. A mismatch produces a device that never appears to switch, or one that appears permanently ON.

**Key Points**

- **Sourcing** supplies current to the load. **Sinking** receives current from the load.
- PNP devices switch the **positive** side. NPN devices switch the **negative** side.
- PNP is the common standard in Europe and much of Asia, and NPN has historically been common in parts of Asia and in older designs. North American practice varies by industry. [Unverified] Regional preference is a generalization, so check each project's specification.
- A PNP sensor drives a **sinking** (current-sinking) PLC input. An NPN sensor drives a **sourcing** (current-sourcing) PLC input.
- IEC 61131-2 defines input types 1, 2, and 3 for 24 VDC digital inputs, which set the ON and OFF thresholds and input currents. [Unverified] Confirm exact threshold values against the current edition of the standard.

---

### Part 1: Terminology

The words "sourcing" and "sinking" describe the direction of **conventional current** relative to the device being discussed. Confusion arises because the same circuit is described differently from the sensor's and from the PLC input's viewpoint.

| Term | Meaning |
| --- | --- |
| Sourcing output | Supplies positive current to the load (PNP transistor) |
| Sinking output | Draws current from the load to 0 V (NPN transistor) |
| Sourcing input | Supplies current out of its terminal into the field device, so the field device must sink (NPN) |
| Sinking input | Accepts current into its terminal from the field device, so the field device must source (PNP) |
| Common (C, COM) | The shared terminal of a group of input or output channels |

**Rule of thumb.** Sourcing devices output **+V**. Sinking devices connect to **0 V**. The pairing that works is always **one sourcing side with one sinking side**.

| Field device | Compatible controller I/O |
| --- | --- |
| PNP sensor (sources current) | Sinking input module |
| NPN sensor (sinks current) | Sourcing input module |
| Controller sourcing output | Load connected to 0 V (load is the sink path) |
| Controller sinking output | Load connected to +24 V |

---

### Part 2: Transistor Output Circuits

#### PNP Output (Sourcing)

The output stage places a PNP transistor (or a PMOS device) between +V and the output wire. When active, the output wire rises to approximately +V minus the saturation drop. When inactive, the output floats (high impedance) or is pulled toward 0 V by the load.

```mermaid
flowchart LR
    V["+24 V"] --> T["PNP output transistor"]
    T -- "Output wire (black)" --> L["Load or PLC input"]
    L --> G["0 V"]
```

The load is connected between the output wire and 0 V. Current flows from +24 V, through the transistor, through the load, to 0 V.

#### NPN Output (Sinking)

The output stage places an NPN transistor (or NMOS device) between the output wire and 0 V. When active, the output wire is pulled down to approximately 0 V plus the saturation drop. When inactive, the output floats.

```mermaid
flowchart LR
    V["+24 V"] --> L["Load or PLC input"]
    L -- "Output wire (black)" --> T["NPN output transistor"]
    T --> G["0 V"]
```

The load is connected between +24 V and the output wire. Current flows from +24 V, through the load, through the transistor, to 0 V.

#### Comparison

| Aspect | PNP (sourcing) | NPN (sinking) |
| --- | --- | --- |
| Switches | Positive supply side | Negative (0 V) side |
| Output ON voltage | Near +V | Near 0 V |
| Output OFF voltage | Near 0 V (with load) | Near +V (with load pulled up) |
| Load connected to | 0 V | +V |
| Typical PLC input type | Sinking input | Sourcing input |
| Fault behavior on short to ground | Output shorts +V to ground (overcurrent protected in most devices) | Output shorted to ground is the same as ON state (a ground fault can look like an active signal) |
| Fault behavior on short to +V | Output at +V looks like ON (a fault can look like an active signal) | Output shorted to +V is a hazardous overvoltage on the transistor |

A field wire accidentally shorted to ground on an NPN circuit indistinguishably resembles an active output, while on a PNP circuit an accidental short to +V looks like an active output. Grounded 0 V systems favor PNP because a wire-to-frame fault (frame ground is often 0 V) does not falsely activate an input. This is one common justification for PNP in machinery. [Inference] The practical impact depends on how the installation grounds its 0 V rail.

---

### Part 3: Sensor Wiring

#### Three-Wire Sensors

Most proximity and photoelectric sensors use three wires. The standard color code (IEC 60947-5-2 and related conventions) is:

| Wire color | Function |
| --- | --- |
| Brown | +V (supply positive) |
| Blue | 0 V (supply negative) |
| Black | Output signal |

| Type | Brown | Blue | Black |
| --- | --- | --- | --- |
| PNP | +24 V | 0 V | Output that goes to +24 V when active |
| NPN | +24 V | 0 V | Output that goes to 0 V when active |

Four-wire sensors add a white wire, commonly a complementary (inverted) output or a teach or diagnostic function. [Unverified] The function of the white wire varies by manufacturer, so consult the datasheet.

#### M12 Connector Pinout (Typical)

For a 4-pin M12 A-coded sensor connector the common assignment is:

| Pin | Wire | Function |
| --- | --- | --- |
| 1 | Brown | +24 V |
| 2 | White | Second output, or teach input |
| 3 | Blue | 0 V |
| 4 | Black | Primary output |

Three-wire sensors commonly use pins 1, 3, and 4. Confirm against the datasheet, since vendors deviate.

#### Normally Open and Normally Closed Outputs

The output may be **NO** (normally open, active when a target is detected) or **NC** (normally closed, active when no target is present), and some sensors provide both. Choosing NC for safety-related monitoring allows a broken wire or lost supply to be detected as a change of state, in line with fail-safe design.

---

### Part 4: Controller Input Modules

#### Sinking Input Module (Accepts PNP Sensors)

The module input terminal connects internally to 0 V through an input circuit (resistor plus optocoupler LED or a transistor-based current limit). A PNP sensor raises the terminal to +24 V, and current flows into the input and back to 0 V.

```mermaid
flowchart LR
    V["+24 V"] --> S["PNP sensor output"]
    S -- "signal wire" --> IN["Input terminal<br/>(current flows in)"]
    IN --> R["Input circuit<br/>(resistor + optocoupler)"]
    R --> C["Module common (0 V)"]
```

#### Sourcing Input Module (Accepts NPN Sensors)

The module supplies +24 V through the input circuit to the terminal. An NPN sensor pulls the terminal down to 0 V, and current flows out of the input, through the sensor, to 0 V.

```mermaid
flowchart LR
    C["Module common (+24 V)"] --> R["Input circuit<br/>(resistor + optocoupler)"]
    R --> IN["Input terminal<br/>(current flows out)"]
    IN -- "signal wire" --> S["NPN sensor output"]
    S --> G["0 V"]
```

#### Bidirectional (Sink/Source Selectable) Inputs

Some modules use opposing optocoupler LEDs, so either polarity works, and the module can accept both PNP and NPN sensors when the common is wired to the appropriate rail. Other modules have a jumper or configuration to select polarity. Verify the module documentation before wiring.

#### IEC 61131-2 Input Types

The standard defines classes for 24 VDC inputs so that sensors and modules from different vendors interoperate. Approximate characteristics [Unverified]. Confirm against the standard:

| Type | Typical input current at ON | Intended use |
| --- | --- | --- |
| Type 1 | About 2 to 3 mA | Switch contacts, limited-power devices |
| Type 2 | About 6 to 7 mA | Contacts and two-wire proximity sensors with higher leakage |
| Type 3 | About 2 mA | Low-power inputs suitable for solid-state sensors with low leakage |

Common thresholds for a 24 VDC input are an ON state above about 15 V and an OFF state below about 5 V, with an undefined region between. Exact values differ by type and by module.

**Input current calculation.** For an input circuit modeled as a series resistor $R_{in}$ with a forward drop $V_{LED}$:

$$I_{in} = \frac{V_{sig} - V_{LED}}{R_{in}}$$

**Worked example.** With $V_{sig} = 24\ \text{V}$, $V_{LED} = 1.2\ \text{V}$, and $R_{in} = 3.3\ \text{k}\Omega$:

$$I_{in} = \frac{24 - 1.2}{3300} \approx 6.9\ \text{mA}$$

The input dissipates about $P = V \cdot I \approx 24 \times 0.0069 \approx 0.17\ \text{W}$ per active channel, which matters for large modules where many channels are active at once.

---

### Part 5: Controller Output Modules

#### Sourcing Output Module (PNP-type)

The output transistor connects the terminal to +24 V when ON. The load connects between the output terminal and 0 V. This is the dominant type in many current platforms.

#### Sinking Output Module (NPN-type)

The output transistor connects the terminal to 0 V when ON. The load connects between +24 V and the output terminal.

#### Relay Outputs

A relay output isolates the switched circuit galvanically and can switch AC or DC loads, with no polarity concerns. Contacts are limited in switching life, speed, and minimum load current. Relay outputs are suited to low-speed switching and mixed voltages.

| Output type | Load voltage | Polarity issue | Speed | Typical use |
| --- | --- | --- | --- | --- |
| Transistor sourcing | DC only | Yes (load to 0 V) | Fast | Solenoids, indicators, small contactors |
| Transistor sinking | DC only | Yes (load to +V) | Fast | Same, with sinking convention |
| Relay | AC or DC | None | Slow (ms range) | Mixed voltages, isolation |
| Triac | AC only | None | AC line | AC loads |

#### Load Current and Inductive Loads

The total output current is limited per channel and per group.

$$I_{load} = \frac{V_{supply}}{R_{load}}$$

For example, a 24 V solenoid coil of 240 Ω draws 100 mA. Verify that the sum of simultaneously active channel currents stays within the module's per-group and per-module limits.

**Inductive kick.** Interrupting current through a coil produces a voltage spike:

$$V_L = -L\,\frac{di}{dt}$$

Use suppression at the coil, such as a flyback diode (for DC coils), an RC snubber, or a varistor (for AC coils). Many modern output modules include internal clamping, but suppression at the load remains good practice. A flyback diode slows the release of a solenoid slightly, so where release time is critical use a diode plus zener arrangement. [Inference] The effect on release time depends on the coil and the suppression network.

---

### Part 6: Two-Wire Sensors and Leakage

Two-wire proximity sensors are wired in series with the load (no separate signal wire), and they draw a small **residual (leakage) current** in the OFF state to power their own electronics, along with a **voltage drop** in the ON state.

$$I_{leak}\ \text{(OFF state, typically 0.5 to 2 mA)}$$

If the leakage current exceeds the input's OFF-state current threshold, the input may stay ON even when the sensor is off. Solutions:

- Choose an input type rated for two-wire sensors (for example an IEC Type 2 input).
- Add a **bleeder resistor** in parallel with the input to shunt the leakage current.

The bleeder resistance is chosen so that the OFF-state voltage at the input stays under the OFF threshold:

$$R_{bleed} \le \frac{V_{OFF,max}}{I_{leak}}$$

**Worked example.** With $V_{OFF,max} = 5\ \text{V}$ and $I_{leak} = 1.5\ \text{mA}$:

$$R_{bleed} \le \frac{5}{0.0015} \approx 3.3\ \text{k}\Omega$$

The bleeder also carries current in the ON state, so check its power rating:

$$P_{bleed} = \frac{V^2}{R_{bleed}} = \frac{24^2}{3300} \approx 0.17\ \text{W}$$

Use a resistor rated with margin (for example 0.5 W or higher).

---

### Part 7: Mixing PNP and NPN, and Conversion

#### What Fails When Polarity Is Mismatched

| Combination | Result |
| --- | --- |
| PNP sensor into a sourcing input | Input never sees a valid ON state, or sees a permanently high level |
| NPN sensor into a sinking input | Input stays at 0 V when the sensor is off and never rises to +24 V when on |
| Correct pairing | Works as designed |

#### Remedies

1. **Replace the sensor** with the matching polarity (simplest).
2. **Select the module's polarity** if it is configurable, or use a bidirectional input.
3. **Use an interposing relay**, which converts any sensor output into a dry contact suitable for any input type.
4. **Use a signal converter module** (PNP/NPN converter, typically optocoupler-based).
5. **Use a programmable sensor** that can be configured for PNP or NPN output through wiring or IO-Link.

A pull-up or pull-down resistor added to an open-collector NPN or PNP output is a valid signal-conditioning technique. The NPN output needs a pull-up to +V for a two-level signal, and a PNP output needs a pull-down to 0 V. Sizing follows:

$$R_{pull} \approx \frac{V_{supply} - V_{OL}}{I_{sink}}\quad\text{(NPN pull-up)}$$

where $V_{OL}$ is the output-low voltage. A value in the low kilohm range is typical, and the choice trades noise immunity (lower R) against power and driver load.

---

### Part 8: Voltage Drops, Current Limits, and Protection

#### Sensor Output Saturation

The output transistor has a saturation voltage drop, typically up to about 1 to 2.5 V at rated current. [Unverified] Consult the datasheet for the exact value. The input then sees:

- **PNP ON level:** $V_{in} = V_{supply} - V_{sat}$
- **NPN ON level:** $V_{in} = V_{sat}$

Cable resistance adds drop:

$$V_{cable} = I\cdot R_{cable}$$

with $R_{cable} = \rho \cdot \frac{2L}{A}$, one-way length $L$, and copper $\rho \approx 0.0175\ \Omega\cdot\text{mm}^2/\text{m}$.

**Example.** A 100 m run of 0.34 mm² wire at 50 mA:

$$R_{cable} = 0.0175\times\frac{200}{0.34} \approx 10.3\ \Omega,\quad V_{cable} \approx 0.51\ \text{V}$$

This is acceptable for most 24 V inputs, but it consumes part of the margin.

**Example: checking the ON-state margin in Python**

```python
def pnp_on_level(v_supply, v_sat, i_a, r_cable):
    return v_supply - v_sat - i_a * r_cable

def pnp_input_ok(v_supply, v_sat, i_ma, length_m, area_mm2, v_on_min=15.0):
    r_cable = 0.0175 * 2 * length_m / area_mm2
    v_in = pnp_on_level(v_supply, v_sat, i_ma / 1000.0, r_cable)
    return round(r_cable, 2), round(v_in, 2), v_in >= v_on_min

print(pnp_input_ok(24.0, 2.0, 50, 100, 0.34))
print(pnp_input_ok(19.2, 2.5, 50, 100, 0.34))   # worst-case low supply
```

**Output**



```
(10.29, 21.49, True)
(19.2, 6.38, False)
```

The second case is flagged as failing because it uses a low supply (19.2 V, which is -20% of 24 V), a larger saturation drop, and a 50 mA load current. A real input draws far less than 50 mA, so this case is a deliberate worst-case exaggeration to show how margin is checked. In practice the input current is a few milliamps, and a much smaller cable drop applies.

#### Short-Circuit and Reverse-Polarity Protection

Most industrial sensors include:

- Short-circuit protection on the output (typically pulsed or limited).
- Reverse-polarity protection on the supply.
- Overload protection and, sometimes, inductive-load clamping.

Output modules may have per-channel current limiting and diagnostic flags. Group fusing protects the wiring.

#### Isolation

Optocouplers isolate field wiring from the controller's logic. Isolation ratings, commonly in the range of hundreds of volts up to a few kilovolts, are stated per module. [Unverified] Check module specifications. Isolation breaks ground loops but does not remove the need for surge and transient protection on long field runs.

---

### Part 9: Wiring Practice, Grounding, and Noise

- Keep the 24 VDC supply for field devices well regulated. Sensor supply ripple can appear as false triggers.
- Use **one 0 V reference** for each I/O group and decide whether 0 V is grounded, in line with site practice and safety standards.
- Route discrete signal cables away from AC power and drive output cables, and use shielded cable for long runs or noisy areas, grounding the shield at one end only in most practice.
- Discrete signals are far less noise-sensitive than analog signals because of wide voltage thresholds, though long parallel runs next to VFD cables can still induce false inputs. Input filter times (commonly 0.5 to 10 ms, configurable) reject short noise pulses.
- Add surge protection on outdoor or inter-building runs.
- Keep 24 V DC and AC voltages in separate conduits or with proper segregation, following the applicable electrical code.

**Input filter and response time.** The effective response time from a real event to a recognized input change includes the sensor's switching frequency limit, the input filter, and the scan cycle:

$$T_{response} \approx T_{sensor} + T_{filter} + T_{scan}$$

A fast pulse shorter than $T_{filter}$ will be missed. Use high-speed or interrupt-capable inputs for counting or encoder signals.

**Sensor switching frequency.** A sensor rated for a switching frequency $f_{max}$ can detect at most $f_{max}$ targets per second, and for a rotating shaft:

$$f_{pulse} = \frac{N_{targets}\cdot \text{RPM}}{60}$$

For 4 targets at 3000 RPM, $f_{pulse} = \frac{4 \times 3000}{60} = 200\ \text{Hz}$.

---

### Part 10: Diagnostics and Safety Considerations

- **Wire-break detection.** With normally-closed sensors, a broken wire produces an input change that the controller reads as a trip. Some modules offer wire-break detection with resistor-terminated contacts.
- **LED indicators.** Most sensors show output state and sometimes stability. Input and output modules have per-channel LEDs, which quickly confirm whether a signal is reaching the terminal.
- **Diagnostic modules.** Some I/O modules report short circuit, overload, or wire break to the controller.
- **Safety functions.** Standard discrete I/O is not sufficient on its own for safety-rated functions (emergency stop, guard interlocks). Use safety-rated devices and safety I/O modules or a safety controller, following the applicable machinery safety standards (for example ISO 13849-1 and IEC 62061). [Unverified] Confirm the applicable standards and required performance level for the machine.
- **IO-Link.** Modern sensors may communicate over IO-Link (a point-to-point digital link on the same M12 connector) and fall back to standard input/output (SIO) mode as PNP or NPN switching. This allows parameterization and diagnostics while retaining discrete behavior.

---

### Part 11: Testing and Commissioning

#### Tools

| Tool | Use |
| --- | --- |
| Digital multimeter | Measure voltage at input terminals, check supply and continuity |
| Clamp meter or milliamp meter | Measure input or load current |
| Test sensor or simulated contact | Substitute a known-good device |
| Jumper wire or forced I/O (controller software) | Simulate signals under safe conditions |
| Loop or I/O tester | Toggle outputs and read inputs quickly |

#### Procedure

1. Identify the polarity of each sensor from its datasheet or label (PNP or NPN), and the input module's sinking or sourcing type.
2. Verify the supply voltage at the sensor terminals under load.
3. Measure the output wire relative to 0 V with the sensor OFF and then ON.
   - PNP: approximately 0 V when OFF, near +24 V when ON.
   - NPN: near +24 V when OFF (with a pull-up or the input's own pull-up), near 0 V when ON.
4. Confirm that the controller input LED and the program status agree with the sensor state.
5. Check outputs by forcing them ON, measuring voltage at the load, and confirming actuator response.
6. Test fault behavior: unplug a sensor, short a signal, and confirm the intended response of the program.
7. Record polarity, tag, terminal, and cable information in the documentation.

**Example: interpreting measurements**

| Measurement (black wire to 0 V) | Sensor OFF | Sensor ON | Conclusion |
| --- | --- | --- | --- |
| A | ~0 V | ~22 V | PNP output |
| B | ~24 V (through pull-up) | ~0.5 V | NPN output |
| C | Floating, unstable reading | Floating, unstable reading | Open-collector output with no load or pull-up connected, or a wiring fault |

A floating reading is normal for a transistor output with no load attached, because an unloaded output transistor that is OFF leaves the wire disconnected. Connect the load or input before judging.

---

### Part 12: Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Input never turns ON | Polarity mismatch (PNP sensor on sourcing input or the reverse), no supply, broken signal wire | Compare the sensor type with the input type, measure supply and signal |
| Input always ON | Two-wire sensor leakage, NPN/PNP mismatch, signal wire shorted to the supply, or a pull-up on a floating input | Measure the input voltage with the sensor disconnected, add a bleeder if needed |
| Input flickers | Noise, loose terminal, marginal supply, or sensor at the edge of its sensing range | Check the supply ripple, terminals, and sensor alignment |
| Sensor LED on, input LED off | Wrong polarity, broken wire, or the common not connected | Verify the wiring at the module common terminal |
| Output LED on, load not energized | Load wired to the wrong rail for the output type, blown fuse, or an open load | Measure the voltage at the load, confirm the sinking or sourcing type |
| Output turns on but load stays partly on | Leakage through a triac or a transistor output into a high-impedance load | Add a load resistor in parallel, or use a relay |
| Solenoid drops out slowly | Flyback diode slows release | Use a diode and zener combination or another suppression scheme |
| Module fault or overload light | Short circuit, load current above the rating, or a shorted sensor | Disconnect field wiring channel by channel |
| Intermittent errors near motor starts | Induced noise on long cables | Reroute cables, add shielding, lengthen the input filter |
| Sensor works on the bench but not in the machine | Supply voltage drop or ground offset in the installation | Measure the voltage at the sensor under operating conditions |

---

### Part 13: Design Checklist

1. Choose one polarity (PNP or NPN) as the project standard, aligned with the controller's I/O modules and site convention, and avoid mixing where possible.
2. Confirm each input module's sinking or sourcing type, and select sensors accordingly.
3. Use three-wire sensors instead of two-wire where possible, to avoid leakage problems.
4. Pick NC contacts or NC-configured outputs for safety-relevant or fault-critical monitoring.
5. Add up load currents per output group and compare them with the module and the supply ratings.
6. Add flyback or snubber suppression on inductive loads.
7. Verify the ON-state voltage margin against the input threshold, including the saturation drop, cable drop, and the low end of the supply tolerance.
8. Select input filter times to balance noise rejection and response time.
9. Use shielded cable and proper routing where the environment is noisy.
10. Use safety-rated devices and modules for safety functions.
11. Label every sensor and cable with polarity, tag, and terminal information, and record it in the drawings.

---

### Conclusion

Discrete I/O signaling reduces to a simple principle: one side of every connection must source current and the other must sink it. PNP outputs source current from +24 V and pair with sinking inputs, while NPN outputs sink current to 0 V and pair with sourcing inputs. Reliable installations depend on identifying the polarity of every device, verifying voltage margins against IEC 61131-2 style thresholds, controlling leakage from two-wire sensors, suppressing inductive loads, and applying sound wiring and grounding practice. Standardizing on one polarity across a project prevents the most common commissioning faults, and interposing relays or converters resolve unavoidable mismatches.

**Related Topics**

- IEC 61131-2 digital input types and threshold definitions
- IO-Link communication and SIO mode
- Two-wire versus three-wire and four-wire sensor technology
- Inductive load suppression techniques
- Safety I/O, safety relays, and ISO 13849-1 performance levels
- Optocoupler isolation and PLC I/O module architecture
- High-speed counter and encoder inputs
- Grounding and 24 VDC power distribution in control panels
- 4-20 mA current loops and 0-10 V voltage signaling