## Soft Starters


### Purpose and Scope

A **soft starter** is a solid-state motor controller that limits the voltage applied to an AC induction motor during starting (and optionally stopping) by controlling the conduction angle of thyristors (SCRs). By ramping the stator voltage gradually from a reduced value to full line voltage, it reduces inrush current, mechanical shock, and supply voltage dips compared with a direct-on-line (DOL) start. Unlike a variable frequency drive (VFD), a soft starter does not change the supply frequency, so the motor runs at line-frequency speed once the ramp is finished.

This reference covers the starting problem, operating principles, power-circuit topologies, starting and stopping methods, parameter selection, sizing, bypass operation, protection functions, harmonic and thermal considerations, wiring, PLC integration (hardwired and fieldbus, including a Structured Text function block), commissioning, troubleshooting, and comparison with other starting methods.

**Key Points**

- A soft starter reduces voltage, and torque falls roughly with the square of voltage, so reduced current always comes at the cost of reduced starting torque.
- The device is a **starter**, not a speed controller. Once the ramp completes, the motor runs at full voltage, and a bypass contactor typically removes the SCRs from the circuit.
- Soft starters are rated for a defined starting duty (start current, start time, starts per hour). Exceeding the duty overheats the SCRs and heatsink.
- Protection features such as electronic overload, phase loss, and shorted-SCR detection are built in on most models, but short-circuit protection must still be provided upstream.
- Parameter names, defaults, wiring terminals, and behaviours differ between manufacturers and firmware versions. Always verify against the product manual and the applicable electrical code edition.

---

### The Motor Starting Problem

#### Inrush Current and Torque

A squirrel-cage induction motor started across the line draws locked-rotor current typically 6 to 8 times full-load current ($I_{FLA}$) while producing a torque that may be 1.5 to 2.5 times rated torque (design-dependent). The consequences include:

- **Voltage dips** on the supply, which can disturb other equipment, trip undervoltage relays, or drop out contactors.
- **Electrical stress** on conductors, protective devices, and motor windings.
- **Mechanical shock** to couplings, gearboxes, belts, and driven machinery, which causes wear, breakage, and process damage (for example water hammer in pumping systems).
- **Utility penalties or limits** on starting current for large motors.

#### Voltage, Current, and Torque Relationships

For an induction motor started at a reduced voltage fraction $k = V/V_{rated}$:

$$I_{start}(k) \approx k \cdot I_{LRA}$$



$$T_{start}(k) \approx k^2 \cdot T_{LRT}$$

where $I_{LRA}$ is locked-rotor current and $T_{LRT}$ is locked-rotor torque at full voltage. Current falls linearly with voltage while torque falls quadratically. This is why the starting torque requirement of the load limits how far the voltage can be reduced.

**Example**

A motor has $I_{LRA} = 7 \times I_{FLA}$ and $T_{LRT} = 180\%$ of rated torque. At a start voltage of $k = 0.5$:

- Starting current: $0.5 \times 7 = 3.5 \times I_{FLA}$.
- Starting torque: $0.25 \times 180\% = 45\%$ of rated torque.

If the load needs 60% of rated torque to break away (for example a loaded conveyor), the motor will not accelerate at $k = 0.5$. The initial voltage, or a current-limit setting, must be raised until motor torque exceeds load torque throughout the acceleration.

[Inference: the quadratic relationship is an idealisation. It neglects saturation and rotor deep-bar effects, and actual torque and current vary with motor design.]

---

### Operating Principle

#### Phase-Angle Control with SCRs

Each phase of a standard soft starter has a pair of SCRs connected inverse-parallel (back-to-back), so one SCR conducts during each half-cycle. The firing angle $\alpha$ (delay from the zero crossing) determines the portion of each half-cycle in which voltage is applied to the motor. A large delay gives low RMS voltage. As $\alpha$ is reduced toward 0°, the RMS voltage approaches full line voltage.

For a purely resistive load, the RMS output voltage is:

$$V_{rms} = V_{line}\sqrt{1 - \frac{\alpha}{\pi} + \frac{\sin(2\alpha)}{2\pi}}$$

with $\alpha$ in radians. For an inductive motor load the conduction continues past the voltage zero crossing, so the exact relationship differs. The firing logic therefore uses the motor current and its zero crossing as feedback rather than relying on this formula. [Inference: the resistive-load equation is used here for illustration only.]

The non-sinusoidal motor voltage during the ramp produces harmonic currents, discussed below.

#### Control Modes in a Nutshell

- **Open loop:** the controller follows a programmed voltage ramp from the initial voltage to full voltage over the set ramp time.
- **Closed loop (current limit):** the controller raises voltage until the motor current reaches a limit, and holds that limit until the motor accelerates.
- **Closed loop (torque or speed ramp control):** an internal motor model estimates torque or speed from voltage and current, and shapes the ramp accordingly. Accuracy is model-dependent, and the achievable result depends on how well the motor parameters are known. [Inference: behaviour varies by manufacturer.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="11">
<text x="350" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Soft Starter Power Circuit (svg_diagram)</text>
<g fill="currentColor" text-anchor="middle">
<text x="60" y="44">L1</text>
<text x="100" y="44">L2</text>
<text x="140" y="44">L3</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="60" y1="50" x2="60" y2="80" />
<line x1="100" y1="50" x2="100" y2="80" />
<line x1="140" y1="50" x2="140" y2="80" />
<rect x="40" y="80" width="120" height="30" />
<line x1="60" y1="110" x2="60" y2="130" />
<line x1="100" y1="110" x2="100" y2="130" />
<line x1="140" y1="110" x2="140" y2="130" />
<rect x="40" y="130" width="120" height="30" />
<line x1="60" y1="160" x2="60" y2="180" />
<line x1="100" y1="160" x2="100" y2="180" />
<line x1="140" y1="160" x2="140" y2="180" />
<rect x="40" y="180" width="120" height="30" />
<line x1="60" y1="210" x2="60" y2="240" />
<line x1="100" y1="210" x2="100" y2="240" />
<line x1="140" y1="210" x2="140" y2="240" />
<circle cx="100" cy="262" r="22" />
<polyline points="200,145 200,120 240,120" />
<polyline points="200,145 200,195 240,195" />
<rect x="240" y="105" width="130" height="30" />
<rect x="240" y="180" width="130" height="30" />
<rect x="420" y="105" width="150" height="105" />
<line x1="160" y1="145" x2="200" y2="145" />
<line x1="370" y1="120" x2="420" y2="120" />
<line x1="370" y1="195" x2="420" y2="195" />
</g>
<g fill="currentColor">
<text x="100" y="99" text-anchor="middle">Q1</text>
<text x="100" y="149" text-anchor="middle">K1</text>
<text x="100" y="199" text-anchor="middle">SOFT STARTER</text>
<text x="100" y="266" text-anchor="middle">M 3~</text>
<text x="170" y="99">Short-circuit device</text>
<text x="170" y="123" font-size="10" />
<text x="305" y="124" text-anchor="middle">Bypass K2</text>
<text x="305" y="199" text-anchor="middle">SCR array</text>
<text x="495" y="150" text-anchor="middle">Control, protection,</text>
<text x="495" y="166" text-anchor="middle">fieldbus, I/O</text>
</g>
<text x="350" y="285" text-anchor="middle" fill="currentColor">Bypass contactor K2 shunts the SCRs at end of ramp.</text>
</svg>

---

### Power-Circuit Topologies

| Topology | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| **Two-phase controlled** | SCR pairs in two phases only. The third phase is connected straight through. | Lower cost, smaller size, lower heat | Asymmetric voltage and current during the ramp, and a DC component can occur in the uncontrolled phase. Not suitable for some applications [verify with manufacturer]. |
| **Three-phase controlled** | SCR pairs in all three phases | Balanced control, better current limit, supports torque and pump control, supports soft stop | Higher cost and heat |
| **Inside-delta (six-wire) connection** | SCRs connected in series with each winding inside the motor delta | Starter carries about $1/\sqrt{3} \approx 0.58$ of line current, so a smaller starter can be used | Requires six motor leads, delta-connected motor, and special wiring. Verify settings and current scaling in the manual. |
| **Line (three-wire) connection** | Starter in series with line conductors | Simple, three motor leads | Starter carries full line current |

**Wiring note:** with an inside-delta connection, the starter parameters (rated current, overload current) are often entered as line current but the device applies the conversion internally. This is manufacturer-specific. Confirm in the manual before commissioning.

---

### Starting Methods

#### Voltage Ramp

The output voltage rises linearly from an **initial voltage** (for example 30% of line) to full voltage over a **ramp time**. It is the simplest method, and it is open loop, so actual current depends on load.

#### Current Limit Start

The controller limits the motor current to a set multiple of $I_{FLA}$ (for example 3 to 4 times) until the motor reaches speed. It is useful when the supply is weak, and the accelerating time depends on the load inertia. A current limit set too low may leave the motor unable to accelerate (stall), so a long-start protection timer should supervise it.

#### Voltage Ramp with Current Limit

Combines both: the voltage ramps and the current limit clamps the current if it exceeds the setting. This is a common default for general loads.

#### Kick Start (Torque Boost)

A short pulse of high voltage (for example 80 to 100% for 0.2 to 2 s) at the start of the ramp breaks away high-static-friction loads (conveyors with stuck material, crushers). It increases inrush for the pulse duration, and so it should be used only when necessary.

#### Torque Control or Speed Ramp Control

The controller estimates motor torque and shapes it for a linear torque or speed rise, which can give smoother acceleration for loads such as conveyors and compressors. Behaviour depends on the manufacturer's algorithm.

#### Pump Control

Dedicated start and stop curves reduce hydraulic transients: for example a start that avoids sudden flow changes, and a stop that coordinates with check-valve closure. The aim is to avoid water hammer.

#### Dual Parameter Sets

Many starters store two or more parameter sets, selected by a digital input, for loads or motors with different start profiles.

---

### Stopping Methods

| Method | Behaviour | Typical use |
| --- | --- | --- |
| **Coast to stop** | Output removed, motor decelerates according to load inertia and friction | Fans, most general loads |
| **Soft stop (voltage ramp down)** | Voltage ramps down over a set time, extending the stopping time | Conveyors (prevent product toppling), pumps (reduce water hammer) |
| **Pump stop** | Optimised ramp-down for hydraulic systems | Centrifugal pumps |
| **DC brake / braking** | Applies DC or other braking current to stop quickly | High-inertia loads such as saws and centrifuges. Available only on some models, and heats the motor. |
| **Slow speed / jog** | Rotates the motor at a fraction of rated speed (for example 1/6 or 1/7) | Positioning, alignment. Not for continuous duty because torque and cooling are low [verify]. |

Soft stop reduces voltage, so a loaded motor will stall below a certain voltage if the load torque exceeds motor torque. For a centrifugal pump the torque falls with speed, so the stop ramp is effective. For a constant-torque conveyor with a heavy load the motor may drop out abruptly before the ramp completes.

---

### Key Parameters and Typical Starting Points

| Parameter | Description | Typical range or starting value |
| --- | --- | --- |
| Motor rated current ($I_e$) | Motor nameplate FLA, used for current limit and overload | Nameplate value |
| Initial (start) voltage / torque | Starting point of the ramp, % of line voltage or torque | 30 to 50% for light loads. Raise until the motor starts to rotate immediately. |
| Ramp time | Time from initial to full voltage | 5 to 30 s typical, up to 60 s or more for high-inertia loads |
| Current limit | Maximum starting current as multiple of $I_e$ | 2.5 to 4.5 times $I_e$ |
| Kick-start level and time | Torque boost pulse | 70 to 100% for 0.2 to 2 s |
| Stop ramp time | Soft-stop duration | 5 to 60 s |
| Overload trip class | Thermal model class (10, 10A, 15, 20, 30) | Class 10 to 20 for general use, 30 for heavy starts |
| Maximum start time | Long-start (stall) protection | Slightly longer than longest normal start |
| Bypass transition delay | Time to close bypass after full voltage reached | Set per manual |
| Underload / jam / unbalance thresholds | Process and phase protection | Set per application |

These are **typical starting values**, not recommended settings. Final values must come from commissioning measurements. [Inference: typical ranges vary by manufacturer and load.]

**Tuning approach**

1. Set rated current and trip class from the motor nameplate and starting time.
2. Start with a moderate ramp time and a current limit around 3 to 3.5 times $I_e$.
3. Set the initial voltage low enough to reduce shock but high enough that the shaft begins turning within about a second.
4. Measure actual acceleration time and peak current, and adjust ramp time and current limit.
5. Verify that the motor reaches full speed before the long-start timer expires, with margin.
6. Confirm the thermal duty (starts per hour, start time) is within the starter's rating.

---

### Sizing and Selection

#### Selection Factors

1. **Motor rated current and voltage:** the soft starter's continuous current rating (at the intended altitude and ambient temperature) must exceed the motor's FLA.
2. **Starting duty:** manufacturers publish ratings as a starting-current multiple for a time at a number of starts per hour (for example 3 times $I_e$ for 30 s, 4 starts per hour). The application must fit within this curve.
3. **Load type:** normal duty (pumps, light fans, conveyors) versus heavy duty (crushers, centrifuges, high-inertia fans). Heavy duty typically needs a starter one or more frame sizes larger or a higher-class rating.
4. **Ambient temperature and altitude:** derate according to the datasheet.
5. **Connection type:** line or inside-delta (see topology).
6. **Bypass:** internal or external. Continuous operation through SCRs is generally for short-duty or special cases and dissipates considerable heat.
7. **Supply conditions:** supply strength, transformer or generator capacity, and allowable voltage dip.
8. **Enclosure and cooling:** IP rating, ventilation, panel temperature.

#### Heat Dissipation

SCR conduction loss is approximately:

$$P_{loss} \approx 3 \times I \times V_{drop}$$

with $V_{drop}$ about 1 V per SCR conducting (an approximation) so a motor drawing 100 A with SCRs in circuit dissipates roughly $3 \times 100 \times 1 = 300$ W (about 3 W per amp is commonly cited as a rule of thumb) [Inference: approximation, verify with the datasheet]. A bypass contactor reduces this to near zero, with contact resistance losses only. Panel ventilation must account for the losses during the ramp and any non-bypassed operation.

**Example**

Select a soft starter for a 75 kW, 400 V, 132 A motor driving a centrifugal pump with a 10 s start at 3 times $I_e$, 3 starts per hour.

- Required current rating: at least 132 A at the panel ambient temperature.
- Starting duty: 396 A for 10 s, 3 starts per hour. Check the manufacturer's rating curve. A typical normal-duty frame rated at 3 times $I_e$ for 30 s would cover this.
- Connection: line connection with internal bypass. If an inside-delta connection were used, the starter current would be about $132 / \sqrt{3} \approx 76$ A, so a smaller frame could be selected. Confirm the motor has six accessible terminals and the starter supports it.
- Protection: upstream short-circuit device and (for IEC) the coordination type specified by the manufacturer.

#### Short-Circuit Protection and Coordination

A soft starter's SCRs are not capable of interrupting a short circuit and may be destroyed by one. A **semiconductor fuse** (for example fast-acting) or a specified breaker is often required to protect the SCRs. In IEC practice, the manufacturer's coordination table specifies Type 1 or Type 2 protection. Type 2 generally needs semiconductor fuses to leave the starter in a serviceable state after a short circuit. [Verify with the manufacturer's tables and the applicable code.]

---

### Bypass Operation

After the ramp finishes and the motor reaches full speed, a bypass contactor closes across the SCRs. Benefits:

- Eliminates SCR heat dissipation, so a smaller enclosure and no fan are needed.
- Improves efficiency and reduces harmonics in running mode.
- Extends SCR life.

Behaviour to understand:

- **Internal bypass** is built into the starter and is typically controlled by the starter itself. The overload protection continues to operate through the starter's current sensing, which stays active in bypass on many models [verify per model].
- **External bypass** uses a separate contactor, often controlled by a "top of ramp" (TOR / up-to-speed) relay output from the starter. If the bypass is external, check whether the starter's current measurement remains in circuit (via CTs) so that overload protection stays active. Otherwise a separate overload relay is required.
- **Soft stop with bypass:** the starter must open the bypass and recover control of the motor before ramping down. This is handled internally by most models. For an external bypass, the stop command typically goes to the soft starter, which controls the bypass opening.
- **Emergency bypass (across-the-line):** some installations provide a manual DOL contactor path for use if the soft starter fails. It requires interlocking so that the soft starter and DOL contactor cannot be energised simultaneously, and it provides only the protection of its own overload relay.

---

### Protection and Diagnostic Functions

| Function | Description |
| --- | --- |
| Electronic motor overload | Thermal model with selectable trip class, normally using the starter's own CTs |
| Phase loss / phase sequence | Detects missing phase and (on some models) incorrect rotation |
| Current unbalance | Trips or alarms when phase currents differ beyond a threshold |
| Long start / stall | Trips if the motor does not reach speed within the set time |
| Jam (running overload) | Rapid rise in current after the motor is up to speed |
| Underload | Current falls below a threshold, indicating loss of load |
| Shorted SCR detection | Detects an SCR failed in short-circuit state, often by measuring current when no start command is active |
| Starter overtemperature | Heatsink temperature sensor trips or limits starts |
| Starts per hour limit | Enforces thermal limits on frequent starts |
| Undervoltage / overvoltage | Supply voltage supervision (models with voltage sensing) |
| Ground fault | Available on some models, via external core-balance CT or internal estimation |
| Thermistor (PTC) input | Direct motor winding temperature protection through a dedicated terminal on some models |
| Event log / trip history | Last trips with timestamps and operating data |

**Important:** The built-in overload protects the motor only if its current setting and trip class are correctly configured and if its current measurement is active in all operating states. Review the manual regarding bypass operation. The motor overload function is not a substitute for a short-circuit protective device.

---

### Harmonics, Power Quality, and Other Effects

- **Harmonics during ramp:** phase-angle control produces odd harmonic currents (5th, 7th, 11th, and so on) while the SCRs are chopping. These are temporary, and once the bypass closes the harmonic content disappears.
- **Power factor:** a soft starter does not improve power factor. The motor's lagging power factor remains, and during the ramp the displacement factor is poor.
- **Power factor correction capacitors:** never place power factor correction capacitors on the **output** (motor side) of a soft starter, because the SCRs can be damaged by capacitor charging current and resonance. Static capacitors, if used, should be connected on the supply side and switched only after the motor reaches full speed (bypass closed). [Verify with the manufacturer's instructions.]
- **Generator supply:** soft starters on generators need attention to voltage regulation, harmonics, and the generator's transient capability. A smaller start current may allow a smaller generator.
- **Cable length and dv/dt:** SCR firing produces voltage steps, but not at the high switching frequency of a VFD, and long cables are generally less problematic than with a VFD. Check the manual for limits.
- **Motor heating:** a long ramp with high current heats the motor and the starter. The motor's locked-rotor thermal withstand time and permissible starts per hour still apply.
- **Torque pulsations:** two-phase controlled starters can produce uneven torque due to asymmetric current. Three-phase control produces a smoother result.

---

### Application Guidance

| Load type | Suitability | Notes |
| --- | --- | --- |
| Centrifugal pump | Excellent | Soft start and soft stop reduce water hammer and pipe stress |
| Fan (light inertia) | Good | Reduces belt shock |
| Fan (high inertia) | Possible | Long ramp, high thermal duty, heavy-duty rating required. Confirm that the motor can accelerate under limited torque. |
| Belt conveyor | Good | Smooth start and stop reduces product spill. Verify breakaway torque. |
| Screw/reciprocating compressor | Fair to good | Torque requirement varies. Check unloaded start. |
| Crusher / mill | Challenging | High breakaway torque. Kick start or oversized starter or alternative. |
| Constant-torque loaded start (hoists, loaded conveyors) | Limited | Reduced voltage reduces torque, so the motor may not start. VFD is often more suitable. |
| Frequent start/stop | Limited | Thermal duty limits starts per hour |
| Speed control required | Not suitable | Use a VFD |
| Multiple motors from one starter | Special cases only | Needs manufacturer approval because individual motor overload protection is required [verify] |

---

### Comparison with Other Starting Methods

| Method | Starting current | Starting torque | Complexity and cost | Notes |
| --- | --- | --- | --- | --- |
| DOL (direct on line) | 6 to 8 times $I_e$ | Full | Lowest | Simplest, but highest inrush and shock |
| Star-delta | About 1/3 of DOL current | About 1/3 of DOL torque | Low | Open-transition switching can cause a current transient. Needs six-lead motor. |
| Autotransformer | $k^2$ times DOL line current (for tap $k$) | $k^2$ times DOL | Medium | Closed-transition options. Bulky. |
| Primary resistor/reactor | Reduced | Reduced | Medium | Rarely used for new installations |
| **Soft starter** | Adjustable (typically 2 to 5 times $I_e$) | Adjustable, falls with $k^2$ | Medium | Smooth, adjustable, fast to commission, no speed control |
| VFD | Can limit to about 1 to 1.5 times $I_e$ | Up to full rated torque at low speed | Highest | Full speed control, highest flexibility, harmonics and EMC considerations |

```mermaid
flowchart TD
    A["Select motor starting method"] --> B{"Speed control needed?"}
    B -- "Yes" --> V["Use VFD"]
    B -- "No" --> C{"Supply or mechanical limits on starting current or shock?"}
    C -- "No" --> D["DOL starter may be sufficient"]
    C -- "Yes" --> E{"Starting torque requirement high at standstill?"}
    E -- "Yes, heavy loaded start" --> F["Consider VFD or oversized soft starter with kick start"]
    E -- "No" --> G{"Frequent starts or very long ramp?"}
    G -- "Yes" --> H["Check thermal duty, consider heavy-duty frame or VFD"]
    G -- "No" --> I["Soft starter with bypass"]
```

---

### Control Circuit and Wiring

#### Typical Terminals (Generic)

| Terminal function | Type | Description |
| --- | --- | --- |
| Control power | Input | Often 24 VDC or 110 to 240 VAC |
| Start / Stop | Digital input | Level or edge-triggered, depending on parameter |
| Reset | Digital input | Clears latched faults |
| Parameter set select / Slow speed / Emergency run | Digital input | Programmable inputs |
| Run / Top-of-ramp (TOR) relay | Relay output | Closes when the motor is at full speed. Often controls an external bypass. |
| Fault relay | Relay output | Opens or closes on trip |
| Programmable relay(s) | Relay output | Alarm, running, ready |
| Analog output | 4 to 20 mA | Motor current or thermal capacity |
| PTC / RTD input | Analog / thermistor | Motor winding temperature |
| Communication port | Fieldbus | Modbus, PROFINET, EtherNet/IP, and others via module or built-in |

Terminal designations are manufacturer-specific, so consult the product manual.

#### Two-Wire and Three-Wire Control

- **Two-wire control:** a maintained contact (selector switch, PLC output) holds the start command. The starter runs while the input is energised. After a power loss or trip reset, the motor may restart automatically if the command is still present, which may be a hazard.
- **Three-wire control:** a momentary start button with a stop button and a seal-in. An interruption of the circuit requires a new start action before the motor restarts.

Select the arrangement to meet the machine's restart requirements. In many systems NFPA 79 and IEC 60204-1 requirements for restart prevention after a power failure or protective trip apply. [Verify applicable clauses and editions.]

#### Typical Control Circuit

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" font-family="sans-serif" font-size="11">
<text x="350" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Soft Starter PLC Control Wiring (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<rect x="40" y="50" width="160" height="230" />
<rect x="460" y="50" width="180" height="230" />
<line x1="200" y1="90" x2="460" y2="90" />
<line x1="200" y1="130" x2="460" y2="130" />
<line x1="200" y1="170" x2="460" y2="170" />
<line x1="200" y1="210" x2="460" y2="210" />
<line x1="200" y1="250" x2="460" y2="250" />
</g>
<g fill="currentColor">
<text x="120" y="72" text-anchor="middle" font-weight="bold">PLC</text>
<text x="550" y="72" text-anchor="middle" font-weight="bold">Soft starter</text>
<text x="50" y="94">DO: Start command</text>
<text x="50" y="134">DO: Reset command</text>
<text x="50" y="174">DI: Fault (healthy = 1)</text>
<text x="50" y="214">DI: Top of ramp / running</text>
<text x="50" y="254">DI: Ready</text>
<text x="470" y="94">Start input</text>
<text x="470" y="134">Reset input</text>
<text x="470" y="174">Fault relay (NC to common)</text>
<text x="470" y="214">TOR relay output</text>
<text x="470" y="254">Ready relay output</text>
<text x="350" y="306" text-anchor="middle">Hardwired emergency stop removes control power or the run input independent of the PLC.</text>
</g>
</svg>

**Wiring good practice**

- Use the fault relay in a **healthy-is-closed** scheme so that a wire break or loss of control power is detected as a fault.
- Keep the emergency stop and safety functions hardwired through an approved safety device. A soft starter's stop input is not a safety function unless the product is certified for it (for example with a Safe Torque Off or safety-rated contactor arrangement).
- To remove power for maintenance, use a line contactor or isolating device. Opening the circuit between starter and motor under load or while the SCRs conduct can damage the starter unless the product permits it.
- Separate control wiring from power conductors, and use shielded cable for analog signals.
- Tighten terminals to the specified torque. Heat at poor connections is a common cause of failure.

---

### PLC Integration

#### Integration Options

| Method | Description | Typical data |
| --- | --- | --- |
| Hardwired I/O | Digital outputs for start/reset, digital inputs for fault/TOR/ready | Basic control and status |
| Analog | 4 to 20 mA output for motor current or thermal state | Current monitoring |
| Fieldbus (Modbus, PROFINET, EtherNet/IP, PROFIBUS, DeviceNet) | Cyclic control word and status word, and acyclic parameters | Control, status, currents, voltage, power, thermal capacity, trip code, counters |
| Hybrid | Fieldbus for data and hardwired for start/stop and safety | Common in critical applications |

Product families that offer soft starters with fieldbus capability include Rockwell SMC series, Siemens SIRIUS 3RW, ABB PSTX, Schneider Altistart, and Eaton S811 / S801 families. [Available features, parameter names, and data maps vary by vendor, model, and firmware version.]

#### Typical Starter States

```mermaid
stateDiagram-v2
    [*] --> Ready
    Ready --> Starting: Start command
    Starting --> UpToSpeed: Ramp complete
    Starting --> Fault: Long start, overload, phase loss
    UpToSpeed --> Running: Bypass closes
    Running --> Stopping: Stop command with soft stop
    Running --> Stopped: Stop command with coast
    Stopping --> Stopped: Ramp down complete
    Running --> Fault: Overload, jam, phase loss, shorted SCR
    Fault --> Ready: Reset and cause cleared
    Stopped --> Ready: Restart interlock elapsed
```

#### Structured Text Function Block (Hardwired Interface)

The following IEC 61131-3 function block supervises a soft starter that is controlled through digital I/O. It handles start sequencing, the up-to-speed (top-of-ramp) timeout, fault latching, the restart interlock, a starts-per-hour limit, a minimum off-time, and a manual reset requirement. It is a supervisory layer. The soft starter's own protection and the hardwired safety circuit remain the primary protections.

```iecst
FUNCTION_BLOCK FB_SoftStarter
VAR_INPUT
    i_xStartReq       : BOOL;           // Start request level (TRUE = run requested)
    i_xFaultReset     : BOOL;           // Operator reset (rising edge)
    i_xReady          : BOOL;           // Starter ready (TRUE = ready)
    i_xFaultOK        : BOOL;           // Starter fault relay, healthy = TRUE
    i_xTopOfRamp      : BOOL;           // Starter up-to-speed / TOR relay
    i_xEStopOK        : BOOL;           // Safety circuit healthy (from safety relay status)
    i_tMaxRampTime    : TIME := T#45S;  // Longest allowed time to reach TOR
    i_tReadyTimeout   : TIME := T#5S;   // Time to wait for ready before fault
    i_tMinOffTime     : TIME := T#60S;  // Minimum off time between starts
    i_iMaxStartsPerHr : INT  := 4;      // Maximum starts per hour
    i_rScan_s         : REAL := 0.1;    // Task cycle time (s)
END_VAR

VAR_OUTPUT
    o_xStartCmd       : BOOL;   // To starter start input
    o_xResetCmd       : BOOL;   // To starter reset input (pulse)
    o_xRunning        : BOOL;   // Motor at full speed
    o_xStarting       : BOOL;   // Ramp in progress
    o_xStartPermit    : BOOL;
    o_xFaultStarter   : BOOL;   // Starter reported fault (latched)
    o_xFaultRamp      : BOOL;   // Ramp timeout (latched)
    o_xFaultNotReady  : BOOL;   // Starter not ready on start request (latched)
    o_xFaultTOR       : BOOL;   // TOR dropped while running (latched)
    o_xAnyFault       : BOOL;
    o_iStartsLastHour : INT;
END_VAR

VAR
    xCmd              : BOOL;
    xStartsOK         : BOOL;
    xOffOK            : BOOL;
    rStartBucket      : REAL := 0.0;   // Leaky bucket for starts per hour
    fbStartReq        : R_TRIG;
    fbReset           : R_TRIG;
    fbCmdEdge         : R_TRIG;
    tonRamp           : TON;
    tonReady          : TON;
    tonOff            : TON;
    tonResetPulse     : TON;
    tonTORLoss        : TON;
END_VAR

// 1. Timers
tonRamp(IN := xCmd AND NOT i_xTopOfRamp, PT := i_tMaxRampTime);
tonReady(IN := fbStartReq.Q AND NOT i_xReady, PT := i_tReadyTimeout);
tonOff(IN := NOT xCmd, PT := i_tMinOffTime);
tonTORLoss(IN := xCmd AND o_xRunning AND NOT i_xTopOfRamp, PT := T#1S);
xOffOK := tonOff.Q;

// 2. Fault latching
IF NOT i_xFaultOK THEN o_xFaultStarter := TRUE; END_IF;
IF tonRamp.Q THEN o_xFaultRamp := TRUE; END_IF;
IF tonReady.Q THEN o_xFaultNotReady := TRUE; END_IF;
IF tonTORLoss.Q THEN o_xFaultTOR := TRUE; END_IF;

// 3. Reset (rising edge, only when starter reports healthy and no start request)
fbReset(CLK := i_xFaultReset);
IF fbReset.Q AND i_xFaultOK AND (NOT i_xStartReq) THEN
    o_xFaultStarter  := FALSE;
    o_xFaultRamp     := FALSE;
    o_xFaultNotReady := FALSE;
    o_xFaultTOR      := FALSE;
END_IF;
o_xAnyFault := o_xFaultStarter OR o_xFaultRamp OR o_xFaultNotReady OR o_xFaultTOR;

// 4. Reset pulse to the starter (about 0.5 s) on operator reset
tonResetPulse(IN := fbReset.Q OR (tonResetPulse.IN AND NOT tonResetPulse.Q), PT := T#500MS);
o_xResetCmd := tonResetPulse.IN AND NOT tonResetPulse.Q;

// 5. Starts-per-hour leaky bucket (drains at max/3600 per second)
rStartBucket := MAX(0.0, rStartBucket - (INT_TO_REAL(i_iMaxStartsPerHr) / 3600.0) * i_rScan_s);
xStartsOK := (rStartBucket + 1.0) <= INT_TO_REAL(i_iMaxStartsPerHr);
o_iStartsLastHour := REAL_TO_INT(rStartBucket);

// 6. Start permission
o_xStartPermit := (NOT o_xAnyFault) AND i_xFaultOK AND i_xReady AND i_xEStopOK AND xStartsOK AND xOffOK;

// 7. Start command (edge-triggered start, level-controlled run, no automatic restart after fault)
fbStartReq(CLK := i_xStartReq);
IF (NOT i_xStartReq) OR o_xAnyFault OR (NOT i_xEStopOK) THEN
    xCmd := FALSE;
ELSIF fbStartReq.Q AND o_xStartPermit THEN
    xCmd := TRUE;
END_IF;

fbCmdEdge(CLK := xCmd);
IF fbCmdEdge.Q THEN
    rStartBucket := rStartBucket + 1.0;
END_IF;

// 8. Status outputs
o_xStartCmd := xCmd;
o_xStarting := xCmd AND NOT i_xTopOfRamp;
o_xRunning  := xCmd AND i_xTopOfRamp;
END_FUNCTION_BLOCK
```

**Example**

Instantiation in a 100 ms periodic task:

```iecst
VAR
    fbPump02      : FB_SoftStarter;
    xHmiStart     : BOOL;
    xHmiReset     : BOOL;
    xDI_Ready     : BOOL;   // %I0.0
    xDI_FaultOK   : BOOL;   // %I0.1  fault relay NC contact, 1 = healthy
    xDI_TOR       : BOOL;   // %I0.2  top-of-ramp relay
    xDI_SafetyOK  : BOOL;   // %I0.3  from safety relay status contact
    xDO_Start     : BOOL;   // %Q0.0
    xDO_Reset     : BOOL;   // %Q0.1
END_VAR

fbPump02(
    i_xStartReq   := xHmiStart,
    i_xFaultReset := xHmiReset,
    i_xReady      := xDI_Ready,
    i_xFaultOK    := xDI_FaultOK,
    i_xTopOfRamp  := xDI_TOR,
    i_xEStopOK    := xDI_SafetyOK,
    i_tMaxRampTime := T#30S,
    i_rScan_s     := 0.1
);

xDO_Start := fbPump02.o_xStartCmd;
xDO_Reset := fbPump02.o_xResetCmd;
```

**Design notes**

- The ramp timeout should be longer than the starter's configured ramp time plus current-limit extension, so that the PLC fault does not occur before the starter's own long-start protection.
- The starter's thermal model and trip logic are the primary protection. The PLC timers supervise the interface and process, and they do not replace the starter's protection.
- `o_xResetCmd` pulses the starter reset input only on operator reset. The edge-triggered `fbStartReq` prevents an automatic restart when a fault clears while the start request is still held.
- The `tonResetPulse` self-latching construct relies on reading the timer's `IN` member. If the target runtime restricts this access, use a separate BOOL for the pulse state.
- Starts-per-hour counting is volatile in this block. For motors with strict duty limits, declare the bucket `RETAIN` or store the history in a persistent structure. [Retain behaviour is platform-dependent.]

#### Fieldbus Control (Generic Pattern)

Fieldbus soft starters usually expose a **control word** and a **status word** in cyclic I/O. A generic pattern (bit assignments are manufacturer-specific):

| Direction | Bit examples | Meaning |
| --- | --- | --- |
| PLC to starter | Start, Stop, Reset, Parameter set select, Slow speed, Coast | Commands |
| Starter to PLC | Ready, Running, Top of ramp, Fault, Warning, Bypass closed, Remote mode | Status |
| Starter to PLC | Phase currents, average current %, thermal capacity used, voltage, power, trip code, starts counter, run hours | Process data |

**Fieldbus good practice**

- Monitor the communication watchdog. If the link fails, the starter's configured fault action (stop, coast, or hold) applies. Select the response that is safe for the process.
- Keep a hardwired path for stop or emergency stop so that loss of the network cannot leave the motor running.
- Map the trip code to HMI messages. Common codes include overload, phase loss, unbalance, long start, shorted SCR, overtemperature, and communication fault.
- Use acyclic parameter access for configuration only during commissioning. Writing parameters cyclically from the PLC can wear non-volatile memory in some products. [Verify with the manufacturer.]

#### Data to Expose on HMI/SCADA

- State (Ready, Starting, Running, Stopping, Fault), trip code, and the last several trips.
- Phase currents, average current as a percentage of $I_e$, and thermal capacity used.
- Starter heatsink temperature and starts in the last hour.
- Ramp time achieved, peak start current, and start count (useful for trending wear).
- Run hours and bypass status.

---

### Commissioning, Testing, and Maintenance

1. **Verify motor and starter data:** nameplate current, voltage, and connection. Confirm the soft starter's rating and duty class suit the load.
2. **Check wiring and torque:** power and control terminals, bypass wiring, motor leads, and earth.
3. **Check supply:** correct voltage, phase sequence (if the starter has sequence detection), and no phase loss.
4. **Uncouple the load if practical** and run the motor to verify the direction of rotation and the starter settings with a short start.
5. **Enter parameters:** rated current, trip class, ramp times, initial voltage, current limit, stop mode, protection thresholds.
6. **Test start with load:** measure the ramp time, peak current, and mechanical behaviour (shock, vibration). Adjust the ramp time and current limit.
7. **Verify bypass:** confirm TOR output and bypass contactor closing at the end of the ramp, and that the overload function remains active in bypass.
8. **Test soft stop:** confirm the process behaviour (conveyor, pump) and that the motor does not stall prematurely.
9. **Test protection and control interface:** emulate faults where safe (for example stop input, fault output response), and confirm the PLC sees fault, ready, and TOR signals correctly.
10. **Test the emergency stop and any safety function** independently of the soft starter.
11. **Record settings** and keep a revision-controlled copy. Back up parameters, which is especially important after firmware updates or device replacement.

**Maintenance items:** clean dust from heatsinks and fans, inspect and torque power terminals, check for discolouration or heat damage, verify cooling airflow, check bypass contactor contacts, and periodically review the event log. Perform live testing only under the site's electrical safety procedures.

---

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Motor does not start, hums | Initial voltage or current limit too low, mechanical load locked, phase loss | Raise initial voltage or current limit, check coupling, measure voltage on all phases |
| Long-start trip | Ramp time too long, current limit too low, high load, low supply voltage | Measure acceleration, raise current limit, check supply voltage, increase maximum start time within motor limits |
| Starts but jerks | Ramp too fast, torque curve mismatch, two-phase starter asymmetry | Lengthen ramp, use current or torque control, check the topology |
| Starter overtemperature trip | Starts too frequent, start too long, poor ventilation, bypass not closing, dirty heatsink | Check duty, ambient, fans, bypass operation, clean heatsink |
| Shorted SCR fault | Failed SCR, overvoltage transient, overcurrent or short circuit, insufficient snubbing | Measure SCR resistance with power off per manual, replace power module if damaged |
| Phase loss trip at start | Blown fuse, loose terminal, supply fault | Check fuses and connections, measure each phase voltage |
| Overload trips in bypass | Real overload, wrong current setting, CT scaling or inside-delta setting error | Verify motor current, rated current parameter, connection type setting |
| Starter OK but motor does not run after TOR | Bypass contactor failed or not wired, TOR not routed | Check bypass control, contactor coil, auxiliary contact |
| Tripped by upstream breaker at start | Current limit too high or disabled, kick start too aggressive, short circuit | Reduce current limit, inspect motor and cables |
| Spurious faults, erratic behaviour | Electrical noise, poor earthing, unshielded cables | Improve earthing and shielding, separate cables, check supply quality |
| Fieldbus control not responding | Local/remote mode, network fault, wrong control word mapping | Check mode selector, network status, address, bit map |
| Soft stop ends abruptly | Load torque higher than motor torque at reduced voltage | Shorten the ramp or use coast stop, check the load profile |

---

### Best Practices and Common Mistakes

**Key Points**

- Set the starter's rated current and trip class from the motor nameplate, and keep the overload function active in all operating states.
- Provide upstream short-circuit protection (and semiconductor fuses if the manufacturer requires them) because the starter cannot interrupt a short circuit.
- Use a bypass contactor for continuous running to reduce heat and extend starter life.
- Do not install power factor correction capacitors on the motor side of a soft starter.
- Check starting torque requirements. A soft starter reduces torque, so a heavy loaded start may need a VFD or an oversized motor and starter.
- Respect the duty rating: starts per hour, start current multiple, and start time.
- Keep emergency stop and safety functions hardwired and independent of the starter and the PLC.
- Prevent automatic restart after faults, and apply the restart behaviour required for the machine.
- Use a healthy-is-closed fault signal to the PLC so that wire breaks are detected.
- Document and back up parameters after commissioning.
- Do not use a soft starter where speed control is needed, and do not run it at slow speed continuously unless the manufacturer approves it.

---

### Standards and Reference Documents

- IEC 60947-4-2: AC semiconductor motor controllers and starters.
- IEC 60947-4-1: contactors and motor starters (electromechanical), relevant for bypass contactors and overload classes.
- IEC 60204-1 and NFPA 79: electrical equipment of industrial machinery, including restart and stop requirements.
- NFPA 70 (NEC) Article 430: motors, motor circuits, and controllers.
- NEMA ICS 7.2 and ICS 2: industrial control and systems.
- UL 508 and related product standards: industrial control equipment.
- IEC 61000 series and IEEE 519: EMC and harmonic limits.
- IEC 61131-3: PLC programming languages, referenced for the function blocks above.

Edition, local amendments, and the authority having jurisdiction determine binding requirements for a given installation.

---

**Conclusion**

A soft starter provides an adjustable, smooth start (and stop) for AC induction motors by controlling stator voltage with SCRs. It reduces inrush current and mechanical shock at modest cost, but reduces starting torque in proportion to the square of the voltage and offers no speed control. Correct application depends on matching the load's torque and duty to the starter rating, providing short-circuit protection and bypass, configuring the built-in protections correctly, and wiring the control interface so that faults and restarts are handled safely. In PLC systems the starter's own protection and the hardwired safety circuit remain primary, while the PLC supervises start sequencing, timing, restart interlocks, and diagnostics.

**Related Topics**

- Motor Protection and Thermal Overloads
- Star-Delta and Autotransformer Starters
- Variable Frequency Drive Fundamentals and Parameterisation
- Motor Control Centers (MCCs) and Intelligent Motor Control
- Semiconductor Fuses and Short-Circuit Coordination
- Harmonics and Power Quality in Motor Circuits
- Pump Control and Water Hammer Mitigation
- Fieldbus Integration of Starters and Drives (EtherNet/IP, PROFINET, Modbus TCP)
- Safe Torque Off and Safety Functions for Motor Control
- Condition Monitoring and Predictive Maintenance of Motor Starters