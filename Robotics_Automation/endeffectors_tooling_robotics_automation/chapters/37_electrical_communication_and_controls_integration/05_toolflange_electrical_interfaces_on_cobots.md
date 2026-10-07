## Tool-Flange Electrical Interfaces on Cobots


### Introduction

A collaborative robot (cobot) exposes a small, fixed set of electrical signals at its **tool flange** (the wrist face where the end-effector bolts on). These signals power and control grippers, sensors, vacuum ejectors, and light tools without a cable run back to the controller cabinet. The set is deliberately minimal: a DC supply, a handful of digital I/O points, optional analog inputs, and often a half-duplex serial line (RS-485). A few models also route Ethernet to the flange.

Designing an end-effector around this interface means treating it as a **constrained, vendor-defined power and signal budget**, not a general-purpose fieldbus. The designer must reason about connector pinout, voltage mode, current limit, output topology (sourcing or sinking), serial configuration, cable routing through a rotating wrist, and what happens to the tool when robot power or safety state changes.

**Key Points**

- Most cobot flanges pair a mechanical interface per ISO 9409-1 (commonly the 50 mm pitch-circle variant with M6 screws) with an 8-pin M8 electrical connector. The ISO designation `9409-1-50-4-M6` encodes a 50 mm pitch circle, 4 holes, and an M6 thread.
- Signal sets, colors, pin numbers, and current limits are **vendor-, model-, and sometimes production-date-specific**. Always verify against the manual for the exact robot and software version before wiring.
- The wrist signals are typically generated locally on a wrist electronics board rather than passed through as raw conductors from the controller, so the arm is not a transparent cable.
- Treat the quoted current ratings as hard budget limits and check whether they apply to continuous or peak current for your model.

---

### Mechanical and Electrical Context

#### The Flange Pair

The mechanical flange sets tool alignment and torque transfer. The electrical connector sits on the wrist housing beside it and mates with a cable or a tool-side receptacle. Typical elements:

| Element | Purpose |
| --- | --- |
| Flange (ISO 9409-1 family) | Mechanical mounting, centering, torque transfer |
| Locating (dowel) hole or pin | Fixes tool orientation so the tool frame is repeatable after reinstallation |
| Wrist electrical connector (often M8, 8-pin) | Power, digital I/O, analog or RS-485 |
| Optional Ethernet connector | High-bandwidth devices (vision, force sensors) on selected models |
| Optional pneumatic port | Not electrical, but frequently co-located on tool changers |

If a tool has no locating feature, its orientation must be documented, since a rotated reinstall changes the tool center point (TCP).

#### Where the Signals Come From

On at least one major cobot family, the tool supply and I/O are generated locally on a wrist-side board rather than routed from the control box. The 12 V or 24 V power at the tool is generated locally at the tool, independent of the control box power. Consequences: [universal-robots](https://forum.universal-robots.com/t/electrical-interfaces/25)

- Tool current limits are set by the wrist electronics, not by the control box 24 V supply.
- Tool I/O is not available to rewire in the control box.
- Signals are reached through the robot's software I/O model (installation settings, scripts, or plug-ins).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-labelledby="t3">
<title id="t3">(svg_diagram) Cobot Tool-Flange Signal Path</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">(svg_diagram) Cobot Tool-Flange Signal Path</text>
<rect x="20" y="80" width="150" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="95" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Robot Controller</text>
<text x="95" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(program, I/O model)</text>
<line x1="170" y1="125" x2="228" y2="125" stroke="#334155" stroke-width="2" marker-end="url(#arr3)" />
<text x="199" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Arm bus</text>
<rect x="230" y="60" width="190" height="130" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="325" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Wrist Electronics</text>
<text x="325" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supply 0 / 12 / 24 V</text>
<text x="325" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Digital I/O drivers</text>
<text x="325" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Analog inputs</text>
<text x="325" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RS-485 transceiver</text>
<line x1="420" y1="125" x2="478" y2="125" stroke="#334155" stroke-width="2" marker-end="url(#arr3)" />
<rect x="480" y="80" width="120" height="90" rx="6" fill="#e2e8f0" stroke="#334155" stroke-width="2" />
<text x="540" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Flange</text>
<text x="540" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Connector (M8)</text>
<line x1="600" y1="125" x2="658" y2="125" stroke="#334155" stroke-width="2" marker-end="url(#arr3)" />
<text x="629" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cable</text>
<rect x="660" y="50" width="220" height="70" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="770" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Gripper / Valve</text>
<text x="770" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(digital I/O or Modbus RTU)</text>
<rect x="660" y="140" width="220" height="70" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="770" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensors</text>
<text x="770" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(PNP/NPN, 4-20 mA)</text>
<line x1="660" y1="125" x2="640" y2="85" stroke="#334155" stroke-width="1" />
<line x1="660" y1="125" x2="640" y2="165" stroke="#334155" stroke-width="1" />
<rect x="20" y="260" width="860" height="130" rx="8" fill="#f8fafc" stroke="#94a3b8" stroke-width="1" />
<text x="40" y="288" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Design constraints at this boundary</text>
<text x="40" y="312" font-family="Arial, sans-serif" font-size="12" fill="#111111">1. Supply voltage mode and current limit are set by wrist electronics and software, not by the tool.</text>
<text x="40" y="332" font-family="Arial, sans-serif" font-size="12" fill="#111111">2. Output topology (PNP, NPN, push-pull) must match the load wiring.</text>
<text x="40" y="352" font-family="Arial, sans-serif" font-size="12" fill="#111111">3. The cable crosses a rotating wrist, so strain relief, bend radius, and torsion life matter.</text>
<text x="40" y="372" font-family="Arial, sans-serif" font-size="12" fill="#111111">4. Tool behavior on power loss and protective stop must be safe (no dropped payload).</text>
</svg>

---

### Signal Families

| Signal family | Typical wrist capability | Typical use |
| --- | --- | --- |
| **DC power** | 0 V (off), 12 V, or 24 V, software-selectable | Grippers, sensors, valve coils |
| **Digital inputs** | 2 (some models 4) | Part-present, gripper open/closed feedback |
| **Digital outputs** | 2 (some models 3 to 4), often selectable PNP / NPN / push-pull | Valve coils, relay drives, vacuum on/off |
| **Analog inputs** | 2, voltage or current mode (often 4-20 mA) | Pressure, distance, or force transducers |
| **RS-485 serial** | Half-duplex differential pair, often shared with the analog input pins | Modbus RTU grippers, serial sensors |
| **Ethernet** | Present on selected models only | Cameras, force/torque sensors, smart grippers |
| **Enable / safety** | Usually not exposed at the wrist as a safety-rated signal | See the safety section |

**Key Points**

- Pin sharing is common: one physical pair may serve as analog inputs **or** RS-485, selected by a software setting.
- Output pins may be repurposed as extra power pins (see dual-pin power below), which removes them from the digital output pool.

---

### Connector Families and Reference Pinouts

The pinouts below are reference examples captured from vendor documentation. **They vary by model, software version, and manufacturing date**, so confirm against the manual for the robot in front of you.

#### Universal Robots e-Series Style

The e-Series datasheet lists the tool flange interface as an M8 8-pin female connector with an EN ISO 9409-1-50-4-M6 mechanical flange, a selectable 12 V or 24 V tool supply, and tool supply current of 600 mA on the smallest model, rising to 1.5 A to 2 A in dual-pin mode and 1 A in single-pin mode on larger models. The wire-color function map from UR documentation (CB3-era and e-Series wording) is: [universal-robots](https://www.universal-robots.com/manuals/latest/en/datasheets/comp_e-serie/)

| Wire color | Function |
| --- | --- |
| Red | 0 V (GND) |
| Gray | POWER (0 V / 12 V / 24 V selectable) |
| Blue | Tool digital output 0 (TO0); also an extra power pin in dual-pin mode |
| Pink | Tool digital output 1 (TO1); also an extra ground pin in dual-pin mode |
| Yellow | Tool digital input 0 (TI0) |
| Green | Tool digital input 1 (TI1) |
| White | Analog input 2 (AI2); RS-485 positive line when serial is enabled |
| Brown | Analog input 3 (AI3); RS-485 negative line when serial is enabled |

A published UR3 table maps Red to GND, Gray to the selectable power pin, Blue and Pink to the two digital outputs, Yellow and Green to the two digital inputs, and White and Brown to the two analog inputs. Forum discussion of the e-Series manual confirms the dual-pin concept, where the first output pin also supplies power alongside the dedicated power pin. **[Unverified]**: the RS-485 A/B polarity assignment to White and Brown. Verify polarity against the current manual before connecting a device, since A/B labeling differs between vendors. [universal-robots](https://forum.universal-robots.com/t/ur3-digital-output-configuration-with-tool-digital-output/23378)[universal-robots](https://forum.universal-robots.com/t/tool-io-digital-output-pnp/32908)

In the PolyScope X interface, the tool output voltage is selectable between 0 V, 12 V, and 24 V and persists over controller restarts, and enabling dual-pin power disables the default tool digital outputs. [universal-robots](https://www.universal-robots.com/manuals/EN/HTML/SW10_12_1/Content/prod-CB5/cb_polyx_digital_out_PolyX.htm)

#### Doosan Robotics Style (M8 8-pin)

The Doosan flange I/O uses an M8 8-pin connector with this pin map: 1 Digital Input 1, 2 Digital Output 1, 3 Digital Output 2, 4 RS485 A, 5 +24 V, 6 RS485 B, 7 Digital Input 2, 8 GND. [doosanrobotics](https://manual.doosanrobotics.com/en/user-manual/3.2.2/3-e-series/flange-i-o)

| Pin | Signal |
| --- | --- |
| 1 | Digital Input 1 |
| 2 | Digital Output 1 |
| 3 | Digital Output 2 |
| 4 | RS485 A |
| 5 | +24 V |
| 6 | RS485 B |
| 7 | Digital Input 2 |
| 8 | GND |

The manual cautions that I/O configuration depends on production date and that pin 5 outputs 24 V at all times while the robot is powered, so tools must be set up so a power cut does not create a hazard such as a falling workpiece. Another manual revision describes the internal supply as selectable between 24 V, 12 V, and 0 V, with digital output 1 selectable as PNP or NPN, and a 24 V mode supply range of 22.8 V to 25.2 V. The differences between manual revisions are themselves a lesson: **pin maps and defaults change across software and hardware versions**. [doosanrobotics](https://manual.doosanrobotics.com/en/user/3.2.0/3.-E-Series/flange-i-o)[doosanrobotics](https://manual.doosanrobotics.com/en/user/2.12.1/3.-E-Series/flange-i-o)

#### UFactory Style (12-pin and 8-pin)

The UFactory xArm documents a 12-pin female avionic-style tool connector: pins 1 and 2 are +24 V, pins 3 and 4 are 0 V, pins 5 and 6 are RS-485 A and B, pins 7 and 8 are tool outputs 0 and 1, pins 9 and 10 are tool inputs 0 and 1, and pins 11 and 12 are analog inputs 0 and 1. An activated digital output is driven to GND, and a deactivated output is open (open collector or open drain). That is a **sinking (NPN-style)** output, so loads connect between +24 V and the output pin. [ufactory](https://docs.xarm.ufactory.cc/4.robotic_electrical_interface.html)[ufactory](https://docs.xarm.ufactory.cc/4.robotic_electrical_interface.html)

The smaller Lite 6 documents an 8-pin connector with a flange referenced to ISO 9409-1-50-4-M6, a 24 V supply range of 20 V to 30 V, and RS-485 lines shared with the analog inputs. A larger variant additionally routes the arm's base Ethernet port through an internal 100 Mbit/s cable to an M8 4-pole Ethernet connector on the end flange. [ufactory](https://docs.lite6.ufactory.cc/4.robotic_electrical_interface.html)[ufactory](https://docs.850.ufactory.cc/4.robotic_electrical_interface.html)

#### FANUC CRX Style

A CRX product listing describes a Tool I/O connector at the J6 wrist with two inputs and two outputs (PNP or NPN), configurable 24 V / 12 V / off power, ground, and either RS-485 or two analog inputs, plus a separate EE connector with three inputs and four outputs (PNP type), 24 V, and 0 V. So one wrist can carry **two distinct interfaces** with different capabilities. Robotiq community notes that its e-Series serial coupling matches the CRX connector pinout and that the CRX bolt pattern is the same as UR's. [equipt](https://www.equipt.com/listings/59437-new-fanuc-robotics-crx-5ia-robots-in-texas)[robotiq](https://dof.robotiq.com/discussion/2218)

For serial devices, FANUC CRX uses a tool interface configured through system variables rather than just a settings page. A FANUC US integration note for a Modbus RTU gripper lists setting the tool power voltage, baud rate, and digital output mode system variables, then power cycling. **[Inference]**: the exact variable values depend on controller software version. [robotiq](https://dof.robotiq.com/discussion/2218)

#### Other Ecosystem Evidence

- Zimmer's tool changer for the ABB GoFa uses a robot-specific plug connecting to the robot tool I/O, with M8 3-pole and 4-pole plugs and IO-Link control. [zimmer-group](https://www.zimmer-group.com/en/products/components/robotics/match-end-of-arm-ecosystem/match-robot-module/abb/products/lwr50f-13-04-a)
- Zimmer's FANUC CRX tool changer variant uses an 8-pole M8 plug with RS-485 control. [zimmer-group](https://www.zimmer-group.com/en/products/components/robotics/match-end-of-arm-ecosystem/match-robot-module/fanuc/products/lwr50f-09-03-a)
- SCHUNK describes robot-specific connection cables where, depending on the manufacturer, either a direct connection to the tool flange is possible or external cabling is required. [schunk](https://schunk.com/us/en/gurippingushisutemu/akusesari/robotto-zhuan-yong-jie-xukeburu-egu-egk-ezu/egk-cnk-sg-abb-gofa/p/000000000001532245)

**Key Points**

- The mechanical bolt pattern is often shared across brands, so a tool that bolts on does **not** imply it electrically fits.
- Many accessory vendors sell **robot-specific adapter cables** rather than relying on a universal pinout.
- Verify pin 1 orientation, keying, and gender before powering anything.

---

### Power Delivery

#### Voltage Modes

Most flanges offer a software-selectable supply of 0 V (off), 12 V, or 24 V. 24 V suits most industrial grippers and valves. 12 V exists for legacy or small devices. Setting a mode the tool does not tolerate can damage it, so **the default at power-up matters**.

| Concern | Guidance |
| --- | --- |
| Default state at boot | Check whether the tool supply starts at 0 V, 12 V, or 24 V, and whether the setting persists |
| Voltage tolerance | Compare the device's allowed range with the flange's regulation band (for example 22.8 V to 25.2 V on one model, 20 V to 30 V on another) |
| Hot-plug | Do not connect or disconnect a powered tool unless the manual allows it |
| Power sequencing | Command the supply on, wait for the device boot time, then start communication |

#### Current Limits and Single-Pin vs Dual-Pin Power

The tool supply current limit is typically small compared to controller cabinet I/O. The e-Series datasheet figure cited earlier shows how limits differ between models and between single-pin and dual-pin modes.

**Dual-pin power** repurposes the two digital output pins as additional supply and ground paths. It roughly doubles the conductors carrying current, which increases the allowed current and reduces voltage drop, at the price of losing both tool digital outputs.

The power relationship and the voltage at the tool are:

$$P = V \cdot I$$



$$V_{tool} = V_{port} - V_{drop}, \qquad V_{drop} = I \cdot \rho \cdot \frac{2L}{A \cdot n}$$

where $L$ is one-way cable length, $A$ the conductor cross-section, $\rho \approx 1.72 \times 10^{-8}\ \Omega\cdot\text{m}$ for copper, and $n$ the number of parallel conductors per leg (1 in single-pin mode, 2 in dual-pin mode).

Capacitive input stages (the tool's own bulk capacitors) draw an inrush current approximated by:

$$I_{inrush} \approx C \cdot \frac{\Delta V}{\Delta t}$$

**Example:** a tool with 100 µF of input capacitance charging to 24 V over 1 ms draws about 2.4 A. This can exceed the flange limit and trip protection even though steady-state draw is small. **[Inference]**: whether the wrist electronics limit peak or only average current is model-dependent. Use soft-start or inrush limiting on the tool side when in doubt.

#### Worked Power Budget

The following was computed with a short script for a hypothetical tool: an electric gripper (0.35 A continuous, 1.10 A for a 200 ms grip peak), a proximity sensor (0.05 A), and a status LED (0.03 A), fed through a 3 m cable of 0.25 mm² conductors.

```python
RHO_CU = 1.72e-8  # ohm*m

def round_trip_drop(i_a, length_m, area_mm2, conductors_per_leg=1):
    r = RHO_CU * (2 * length_m) / ((area_mm2 * 1e-6) * conductors_per_leg)
    return r, i_a * r

loads = {"electric gripper (continuous)": 0.35, "proximity sensor": 0.05, "status LED": 0.03}
peak_gripper = 1.10
cont = sum(loads.values())
peak = cont - loads["electric gripper (continuous)"] + peak_gripper
print(f"Continuous load: {cont:.2f} A  ({cont*24:.1f} W at 24 V)")
print(f"Peak load      : {peak:.2f} A  ({peak*24:.1f} W at 24 V)")
for limit, name in ((0.6, "600 mA single-pin port"), (1.0, "1 A single-pin"), (2.0, "2 A dual-pin")):
    print(f"  vs {name:<24}: continuous {'OK' if cont <= limit else 'EXCEEDS'}, peak {'OK' if peak <= limit else 'EXCEEDS'}")

r1, v1 = round_trip_drop(1.0, 3.0, 0.25, 1)
r2, v2 = round_trip_drop(1.0, 3.0, 0.25, 2)
print(f"3 m cable, 0.25 mm2, 1.0 A, single conductor per leg: R = {r1:.3f} ohm, drop = {v1:.2f} V")
print(f"Same cable, two conductors per leg (dual-pin)       : R = {r2:.3f} ohm, drop = {v2:.2f} V")
c, dv, dt = 100e-6, 24.0, 1e-3
print(f"Inrush into {c*1e6:.0f} uF over {dt*1e3:.0f} ms: I ~ {c*dv/dt:.2f} A")
```

**Output:**

```text
Continuous load: 0.43 A  (10.3 W at 24 V)
Peak load      : 1.18 A  (28.3 W at 24 V)
  vs 600 mA single-pin port  : continuous OK, peak EXCEEDS
  vs 1 A single-pin          : continuous OK, peak EXCEEDS
  vs 2 A dual-pin            : continuous OK, peak OK
3 m cable, 0.25 mm2, 1.0 A, single conductor per leg: R = 0.413 ohm, drop = 0.41 V
Same cable, two conductors per leg (dual-pin)       : R = 0.206 ohm, drop = 0.21 V
Inrush into 100 uF over 1 ms: I ~ 2.40 A
```

The result shows the typical trap: continuous draw fits comfortably, but the grip peak does not fit a single-pin limit. The remedies are a dual-pin supply, a tool-side energy buffer, a lower-current gripper profile, or an external supply wired to the tool.

**Key Points**

- Budget for **peak and inrush**, not only continuous current.
- Voltage drop matters most with long cables and 12 V mode.
- External tool power exists as an option (a separate supply to the tool), but its ground must be bonded correctly to avoid ground loops and shared-return errors.

---

### Digital I/O

#### Output Topologies

| Topology | Active state | Load wiring | Notes |
| --- | --- | --- | --- |
| **PNP (sourcing)** | Output drives toward +V | Load between output and 0 V | Common in European and most industrial sensors and valves |
| **NPN (sinking)** | Output pulls to 0 V | Load between +V and output | Open-collector style, seen on several cobot tool outputs |
| **Push-pull** | Drives both high and low | Either, within current limits | Higher drive and faster edges |

On e-Series robots, URScript offers a tool digital output mode function with sinking/NPN, sourcing/PNP, and push-pull modes, plus a tool output mode function that switches between digital output mode and dual-pin power mode; forum staff noted this functionality is e-Series only. [universal-robots](https://forum.universal-robots.com/t/change-digital-tool-ouput-mode-pnp-to-npn/6037)

Wiring rules that prevent the most common failures:

1. **Match the topology to the load.** A PNP-wired valve on an NPN-configured output never energizes.
2. **Check per-pin current.** Tool outputs are signal-level, not power drivers. A valve coil of 1 to 2 W draws roughly 40 to 80 mA at 24 V, which is usually acceptable, but a relay-less motor is not.
3. **Suppress inductive kickback.** Use a flyback diode across coils unless the valve has an integrated suppressor.
4. **Never assume the default.** Read back the configured mode before enabling the tool.

#### Digital Inputs

Tool inputs typically expect 24 V logic levels. For 24 V DC inputs, IEC 61131-2 Type 1 inputs treat roughly 15 V to 30 V as ON and up to about 5 V as OFF **[verify the exact thresholds in the cobot's datasheet]**. Practical points:

- Use sensors whose output type (PNP or NPN) matches the input's sinking or sourcing design.
- Add debouncing in software for mechanical limit switches and reed switches.
- A floating input can read either state, so use sensors with defined off-state behavior, or pull-downs where permitted.

#### Analog Inputs

Tool analog inputs commonly accept 0 to 10 V or 4 to 20 mA and are **non-differential** on at least one family. This has two consequences:

- Common-mode noise (long cables, nearby drives) shows up directly in the reading, so use shielded cable and short runs.
- A 4 to 20 mA loop is generally more robust than 0 to 10 V on a rotating cable, and a reading below about 3.6 mA flags a broken wire.

**Key Points**

- Digital outputs are for **signals and small loads**, not power switching.
- Always read back the output mode and supply voltage during commissioning.
- Prefer current-mode analog inputs for noisy or long runs.

---

### RS-485 Serial and Tool Communication

#### Why RS-485 Is the Default Smart-Tool Link

RS-485 (TIA/EIA-485) is a differential, half-duplex multi-drop physical layer. It tolerates noise and long runs and needs only two signal conductors, which suits the pin-limited wrist. Most electric grippers speak **Modbus RTU** over it, though some use vendor-specific serial protocols.

Physical-layer considerations:

- **Polarity labels differ.** Vendors label the pair A/B, D+/D−, or +/−, and conventions conflict. If a device is silent, swap the pair before suspecting the protocol.
- **Termination:** a 120 Ω resistor at each end of long or fast links. Very short wrist cables at modest baud rates often work unterminated, but fast links may need it **[environment-dependent]**.
- **Biasing:** fail-safe bias resistors keep an idle bus in a defined state. Check whether the robot side, the tool side, or neither provides bias.
- **Shared pins:** on families where the pair doubles as analog inputs, the serial mode must be explicitly enabled.

#### Enabling the Serial Interface on a Cobot

On Universal Robots, enabling the Tool Communication Interface (TCI) repurposes the tool analog inputs for serial communication, configured in URScript with a set-tool-communication function, while a set-tool-voltage function sets the supply level; many RS-485 tools additionally require a URCap backend contribution to handle the communication. [universal-robots](https://docs.universal-robots.com/PolyScopeX_SDK_Documentation/build/SDK-v0.15/HowToGuides/tool-connector.html)

A hedged URScript sketch (function names from vendor documentation; **verify signatures and parameter meanings against the URScript manual for your software version**):

```text
# URScript sketch (illustrative; not validated against a specific release)
set_tool_voltage(24)                  # supply on, 24 V mode
sleep(0.5)                            # allow the tool to boot
set_tool_digital_output_mode(0, 2)    # TO0 sourcing / PNP (if the dual-pin mode is off)
set_tool_digital_output_mode(1, 2)    # TO1 sourcing / PNP

# Serial: enable TCI (analog inputs become the RS-485 pair)
# set_tool_communication(enabled, baud_rate, parity, stop_bits, rx_idle_chars, tx_idle_chars)
set_tool_communication(True, 115200, 0, 1, 1.5, 3.5)

set_tool_digital_out(0, True)         # example: energize a valve
```

**[Inference]**: the parity encoding (0 = none, 1 = odd, 2 = even) and idle-character semantics match common UR documentation but should be confirmed per version.

#### Modbus RTU Over the Wrist

A Modbus RTU frame is: address (1 byte), function code (1 byte), data, CRC-16 (2 bytes, low byte first). Each character on the wire is 11 bits (start, 8 data, parity, stop) in the default even-parity configuration, and frames are delimited by silent intervals of at least 3.5 character times (a fixed 1.75 ms at baud rates above 19,200).

The wire time of a request/response pair is:

$$t_{frame} = \frac{11 \cdot N_{bytes}}{f_{baud}}$$



$$t_{poll} = t_{req} + t_{turnaround} + t_{resp} + t_{silence}$$

The following sketch builds a standard "read one holding register" request, parses a response with CRC verification, and reports wire time. Register addresses and the slave address are illustrative. A real gripper's register map comes from its manual.

```python
import struct

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def build_read_holding(slave: int, addr: int, count: int) -> bytes:
    pdu = struct.pack(">BBHH", slave, 0x03, addr, count)
    return pdu + struct.pack("<H", crc16_modbus(pdu))   # CRC low byte first

def parse_read_response(frame: bytes, slave: int):
    if len(frame) < 5:
        raise ValueError("frame too short")
    body, rx_crc = frame[:-2], struct.unpack("<H", frame[-2:])[0]
    if crc16_modbus(body) != rx_crc:
        raise ValueError("CRC mismatch")
    if body[0] != slave:
        raise ValueError("unexpected slave address")
    if body[1] & 0x80:
        raise ValueError(f"Modbus exception 0x{body[2]:02X}")
    n = body[2]
    return list(struct.unpack(f">{n // 2}H", body[3:3 + n]))

def frame_time_ms(n_bytes: int, baud: int, bits_per_char: int = 11) -> float:
    return n_bytes * bits_per_char / baud * 1000.0

req = build_read_holding(0x01, 0x0000, 1)
print("Request :", " ".join(f"{b:02X}" for b in req))

body = bytes([0x01, 0x03, 0x02, 0x00, 0x64])
resp = body + struct.pack("<H", crc16_modbus(body))
print("Response:", " ".join(f"{b:02X}" for b in resp))
print("Decoded :", parse_read_response(resp, 0x01))

for baud in (115200, 1_000_000):
    t = frame_time_ms(len(req), baud) + frame_time_ms(len(resp), baud)
    print(f"{baud:>8} baud: request+response wire time = {t:.3f} ms")
```

**Output:**

```text
Request : 01 03 00 00 00 01 84 0A
Response: 01 03 02 00 64 B9 AF
Decoded : [100]
  115200 baud: request+response wire time = 1.432 ms
 1000000 baud: request+response wire time = 0.165 ms
```

Wire time excludes the inter-frame silent interval and the device's turnaround time, so a practical poll at 115,200 baud takes noticeably longer than 1.4 ms. At typical gripper command rates this is acceptable, but it rules out serial links for tight, synchronized motion loops.

#### Startup Sequence for a Serial Tool

```mermaid
sequenceDiagram
    participant P as Robot Program
    participant W as Wrist Electronics
    participant T as Tool (Modbus RTU)
    P->>W: Set tool voltage (24 V)
    W->>T: Supply applied
    Note over T: Tool boot time (device-specific)
    P->>W: Enable serial (baud, parity, stop bits)
    P->>T: Read status register
    T-->>P: Status (ready / fault)
    alt Tool ready
        P->>T: Write activation / calibration
        T-->>P: Acknowledge
        P->>T: Command grip (position, force, speed)
        T-->>P: Status (moving, in position, object detected)
    else No response
        P->>P: Retry, check polarity and baud, raise fault
    end
```

**Key Points**

- Serial is the standard path to **smart tools**, but it needs matching baud rate, parity, stop bits, slave address, and polarity on both ends.
- Add a boot delay after power-up and a timeout-plus-retry policy for every transaction.
- Treat serial grip commands as non-deterministic. Use a digital line for any signal that must be hard real-time.

---

### Cabling, Connectors, and EMC

| Topic | Practice |
| --- | --- |
| Connector type | M8 is common at the wrist. Use the correct coding, pin count, and gender, and use locking (screw or snap) rather than friction fit |
| Cable type | Use cable rated for continuous flexing and torsion, since the last joint rotates the tool and often the cable |
| Routing | Leave a service loop so full joint travel never tensions the cable, and keep the bend radius above the manufacturer's minimum |
| Strain relief | Clamp near the flange and near the tool, and never let the connector carry cable weight |
| Shielding | Terminate the shield at one defined point to avoid ground loops, and follow the robot and cable vendor's guidance |
| Separation | Keep serial and analog cables away from motor power cables and welding or servo-drive wiring |
| Mass | Cable, connectors, and adapters count toward payload and center-of-gravity calculations |
| Environment | Check the protection rating of the connector and mating cable against washdown, dust, or coolant exposure |

Each additional conductor, adapter, and tool-changer contact adds resistance and a failure point, so minimize mated interfaces on the power path.

---

### Safety Considerations

Tool I/O is a **control-level** interface, not a safety circuit, unless the manufacturer explicitly documents a safety rating for specific signals.

- **Power-loss and stop behavior.** One manufacturer warns that its 24 V pin stays energized whenever the robot is powered, so the tool and gripper must be set up so that cutting power does not create hazards such as a falling workpiece. Choose grippers that **hold the part on power loss** (spring-closed, self-locking, or check-valve-backed vacuum), or document the residual risk. [doosanrobotics](https://manual.doosanrobotics.com/en/user/3.2.0/3.-E-Series/flange-i-o)
- **Safe state at boot and fault.** Define each output's state before the program starts and after a fault. Verify the supply default (0 V versus 24 V) does not unintentionally actuate the tool.
- **Collaborative operation.** The tool and workpiece, not only the arm, determine contact hazards. Sharp edges, pinch points at fingers, and clamping forces require a risk assessment consistent with the applicable robot-safety standards (ISO 10218 and, for collaborative operation, the associated guidance on contact forces; confirm the current edition and scope for your market).
- **Safety-rated functions.** If the gripper force limit or tool-change interlock is itself a safety function, implement it with safety-rated devices and wiring, and do not rely on a standard digital output.
- **Hot-plug and live work.** Switch the tool supply to 0 V and follow lockout practice before changing cables or tools unless the manual states otherwise.

---

### Integration Patterns

| Pattern | Description | Best for | Trade-offs |
| --- | --- | --- | --- |
| **Direct digital I/O** | Wrist outputs drive valves, inputs read sensors | Pneumatic grippers, vacuum, simple tools | Few signals, no parameterization, no rich diagnostics |
| **RS-485 / Modbus RTU** | Smart gripper on the serial pair | Electric grippers with position, force, speed | Needs serial setup, plug-in or driver support, non-deterministic timing |
| **IO-Link via tool-side master** | Adapter or tool changer with IO-Link master or hub on the wrist | Several sensors and actuators behind few wires | Extra hardware, mass, and configuration |
| **Ethernet through the flange** | Camera, smart gripper, or force sensor on the tool Ethernet | High-bandwidth devices | Model-dependent availability, cable rating, and network configuration |
| **Robot-specific adapter or tool changer** | Vendor cable or changer maps the wrist pins to a standard device interface | Mixed ecosystems and quick tool swaps | Cost, extra contact resistance, vendor lock-in |
| **External controller box** | Gripper controller in a cabinet with its own supply and fieldbus | High-power or multi-axis tools | Longer cable run through the arm or dress pack |

```mermaid
flowchart TD
    A[Define tool requirements] --> B{Needs more than 2 digital signals or parameter control?}
    B -- no --> C{Load current within wrist limits?}
    C -- yes --> D[Direct digital I/O]
    C -- no --> E[Valve or relay stage with external power]
    B -- yes --> F{High bandwidth device, camera or force sensor?}
    F -- yes --> G{Ethernet at the flange?}
    G -- yes --> H[Use flange Ethernet]
    G -- no --> I[Route Ethernet externally or use an external controller]
    F -- no --> J{Serial protocol supported by the tool?}
    J -- yes --> K[RS-485 Modbus RTU via tool communication]
    J -- no --> L{Multiple devices on the tool?}
    L -- yes --> M[IO-Link master or hub on the tool]
    L -- no --> N[Use the vendor adapter or external controller]
```

**Key Points**

- Start from the **simplest interface that meets the requirement**. Direct I/O is the most robust and the easiest to diagnose.
- Move to serial when the tool needs position, force, speed, or status registers.
- Move to an IO-Link hub or external controller when the tool outgrows the wrist's pin and current budget.

---

### Commissioning Checklist

1. Identify the exact robot model, software version, and manufacturing date, then obtain the matching manual.
2. Confirm connector gender, pin count, keying, and pin 1 orientation on the robot and the tool cable.
3. Measure the tool supply with the tool disconnected, at each voltage mode, using a meter.
4. Set the supply to 0 V. Connect the tool. Raise the supply to the tool's required voltage.
5. Verify output topology (PNP, NPN, or push-pull) and read back each output state.
6. Exercise each digital input manually and confirm the software shows the expected state.
7. For serial tools, enable the interface, match baud rate, parity, and stop bits, and test a read transaction before any write.
8. Measure peak current during a worst-case cycle (grip with load, reversal, stall), and compare with the limit.
9. Cycle robot power, trigger a protective stop, and pull the tool cable to confirm the tool fails safe.
10. Record the configuration (voltage, modes, serial parameters, pinout) with the tool documentation.

---

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Tool does not power up | Supply mode at 0 V, wrong pins, blown protection, cable fault | Measure voltage at the connector, check the installation setting, check the cable continuity |
| Tool resets during grip | Peak current over limit, voltage sag, inrush | Measure voltage at the tool under load, check for dual-pin mode, add buffering |
| Output never energizes the valve | Topology mismatch, load wired to the wrong rail, dual-pin mode active | Read the output mode, confirm wiring, confirm the outputs are not repurposed as power |
| Input stuck high or low | Sensor type mismatch (PNP/NPN), floating input, wrong pin | Measure the input pin, check the sensor datasheet, add a pull resistor where allowed |
| No serial response | A/B swapped, wrong baud or parity, interface not enabled, wrong slave address, tool not booted | Swap the pair, scan baud and parity, verify the enable setting, add a boot delay |
| Intermittent CRC errors | Noise, long unshielded cable, missing termination, shared return | Reroute, shield, lower the baud rate, add termination |
| Analog reading drifts | Ground offset, noise pickup, wrong range mode | Use current mode, shorten the cable, check the shield termination |
| Works on bench but fails in motion | Cable fatigue, connector strain, flexing intermittents | Wiggle-test while monitoring signals, check strain relief and bend radius |
| Tool drops part on stop | Gripper not self-holding, supply cut at stop | Change the gripper type, add a check valve, rework the stop behavior |

---

### Conclusion

The cobot tool flange is a compact, opinionated electrical interface: a switchable supply, a few digital points, optional analog or serial lines, and sometimes Ethernet. The mechanical flange standard is widely shared, but the electrical details are not, so success depends on verifying the pinout, voltage mode, output topology, and current limits for the exact robot and software release. Budget for peak and inrush current, configure and read back every mode, plan the cable for continuous wrist rotation, and make the tool fail safe on power loss. When the tool outgrows the wrist's limits, move up the integration ladder to RS-485 smart tools, an IO-Link hub, flange Ethernet, or an external controller.

---

**Related Topics**

- Tool changer electrical modules and signal pass-through design
- IO-Link devices, masters, and parameterization on end-effectors
- Modbus RTU register maps for electric grippers
- Industrial Ethernet and fieldbus connectivity at the wrist (EtherCAT, PROFINET, EtherNet/IP)
- Cable selection for torsion and flex in dress packs
- EMC, shielding, and grounding for robotic cells
- Functional safety for grippers and tool-change interlocks
- Gripper fail-safe design (self-holding mechanisms, vacuum check valves)
- Power electronics for tooling: inrush limiting, buffering, and surge protection
- Payload and center-of-gravity effects of cabling and adapters