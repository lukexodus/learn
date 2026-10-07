## Discrete Sensors: Limit Switches and Proximity Sensors


### Overview

A **discrete sensor** (also called a binary or digital sensor) reports only two states to the PLC: **ON** (actuated, detected, logic 1) or **OFF** (not actuated, not detected, logic 0). Discrete sensors answer yes/no questions: Is the part present? Has the cylinder reached the end of its stroke? Is the guard door closed?

Two of the most widely used families are:

- **Limit switches:** electromechanical devices actuated by **physical contact** with a moving object.
- **Proximity sensors:** solid-state devices that detect an object **without contact**, using inductive, capacitive, magnetic, or optical sensing principles.

A PLC discrete input card reads the voltage or current state of the sensor circuit once per input scan and stores it as a bit in the input image table.

**Key Points**

- The choice between a limit switch and a proximity sensor depends on target material, sensing distance, environment, switching speed, required life, and cost.
- Wiring style (sourcing or sinking), contact configuration (normally open or normally closed), and supply voltage must match the PLC input module.
- Specifications, wiring colors, and connector pinouts follow common conventions but vary by manufacturer and model; always confirm against the datasheet.

### Signal Fundamentals

#### Contact Configuration

| Term | Abbreviation | State at rest (not actuated) | State when actuated |
| --- | --- | --- | --- |
| Normally Open | NO | Open (no conduction) | Closed |
| Normally Closed | NC | Closed (conducting) | Open |
| Changeover (SPDT) | C/O | One NO and one NC contact sharing a common | Contacts swap |

"Normal" refers to the **unactuated, de-energized state** of the device, not to the state of the machine or process.

#### Fail-Safe Wiring Principle

An NC contact in series with a control circuit causes a **broken wire, loose terminal, or failed device to be seen as an actuated or fault condition**, since the circuit opens. An NO contact fails silently: a broken wire looks the same as "nothing detected."

| Application | Preferred contact | Reason |
| --- | --- | --- |
| Emergency stop, guard door, over-travel limit | NC (wired for fail-safe) | Wire break produces a stop |
| Part-present, position-reached indication | NO (common) | Convenient logic; add diagnostics or timeouts |

**Key Points**

- Safety functions use NC contacts, often with redundant or positively driven contacts and safety-rated relays or safety PLC inputs. A standard discrete input is not a substitute for a safety-rated circuit.
- In PLC logic, an NC field device wired to an input yields a **1 while healthy and unactuated**, which inverts the intuitive "1 = detected" reading. Document this in the tag description.

#### Sinking and Sourcing

Discrete DC input cards and DC sensors are described by current direction relative to the device.

| Term | Meaning |
| --- | --- |
| **Sourcing** | The device supplies (pushes out) current to the load |
| **Sinking** | The device receives (pulls in) current from the load, connecting to 0 V |

For a three-wire DC transistor-output sensor:

| Sensor output type | Output transistor | Pairs with input card type |
| --- | --- | --- |
| **PNP** (sourcing output) | Switches +V to the output line | **Sinking** input card (common at 0 V) |
| **NPN** (sinking output) | Switches 0 V to the output line | **Sourcing** input card (common at +V) |

PNP is the common convention in Europe and much of the world today, while NPN has historically been more common in parts of Asia. Confirm by datasheet, since regional practice is not a guarantee.

```mermaid
flowchart LR
    subgraph PNP_Sensor[PNP sensor to sinking input]
        P1[+24V] --> P2[Sensor]
        P2 -->|Signal| P3[PLC Input]
        P3 --> P4[Input common 0V]
    end
    subgraph NPN_Sensor[NPN sensor to sourcing input]
        N1[+24V Input common] --> N2[PLC Input]
        N2 -->|Signal| N3[Sensor]
        N3 --> N4[0V]
    end
```

#### Typical DC Input Electrical Levels

Values are typical for 24 V DC input modules and vary by model:

| Parameter | Typical value |
| --- | --- |
| Nominal voltage | 24 V DC |
| ON threshold | Approximately 15 V DC or higher |
| OFF threshold | Approximately 5 V DC or lower |
| Input current when ON | Roughly 2 to 8 mA |

### Limit Switches

#### Construction and Operation

A mechanical limit switch has an **actuator** (lever, plunger, or wobble stick) that transfers motion to an internal **snap-action** or **slow-action** contact block. When the target pushes the actuator past its **operating point**, the contacts change state.

| Component | Function |
| --- | --- |
| Actuator (head) | Interfaces with the moving target |
| Operating mechanism | Converts actuator travel into contact motion |
| Contact block | NO, NC, or changeover contacts |
| Enclosure | Protects against dust, liquids, and impact |
| Conduit or cable entry | Wiring interface |

#### Actuator Types

| Actuator | Typical use |
| --- | --- |
| Plunger (push pin) | Direct, short-travel linear contact; precise repeatability |
| Roller plunger | Cam-driven applications, reduces wear |
| Roller lever | Common on conveyors and machine slides |
| Adjustable rod lever | Flexible positioning of the trip point |
| Fork lever (maintained) | Two-direction actuation that latches until reset in reverse |
| Wobble (cat whisker) | Actuation from any direction, low force |

#### Key Terms

| Term | Definition |
| --- | --- |
| **Pretravel** | Actuator travel from the free position to the operating point |
| **Overtravel** | Additional travel allowed beyond the operating point without damage |
| **Differential travel (hysteresis)** | Distance between operate and release points |
| **Operating force** | Force needed to trip the contacts |
| **Repeatability** | Consistency of the trip position over repeated operations |

The actuator must be mounted so the target does not drive it beyond its rated overtravel, since that damages the mechanism.

#### Contact Ratings

Limit switch contacts are rated for a specific voltage and current, and different values apply for AC and DC and for resistive versus inductive loads. When switching PLC inputs the current is small (milliamps), which can cause **poor contact wetting** if the contacts were previously used at high current.

| Consideration | Guidance |
| --- | --- |
| Dry-circuit (low-current) switching | Use contacts rated for low-level signals (for example, gold-plated or bifurcated) for PLC inputs |
| Mixed high- and low-level use | Avoid using the same contact block for both |
| Contact bounce | Typically a few milliseconds; handled by input filtering |

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Robust, simple, and easy to diagnose | Mechanical wear limits life |
| Works with any solid target material | Needs physical contact, so it can be damaged by overtravel |
| Handles higher currents directly | Slower response and lower switching frequency |
| Clear visible position indication | Contact bounce and contamination sensitivity |
| Positive-opening contacts available for safety | Alignment and mounting effort |

### Proximity Sensors

#### General Principle

A proximity sensor generates a field or beam, detects a change caused by a target, and produces a solid-state switching output. It has no moving contacts, so it offers long life and high switching speed.

**Key terms**

| Term | Definition |
| --- | --- |
| **Nominal sensing distance ($S_n$)** | Rated distance at which the sensor is specified to switch, for a standard target |
| **Assured operating distance ($S_a$)** | Distance within which reliable switching is guaranteed over temperature and voltage variation |
| **Hysteresis** | Difference between the operate and release distances |
| **Repeat accuracy** | Variation in the switching point under constant conditions |
| **Switching frequency** | Maximum on/off cycles per second |
| **Flush (shielded)** | Mounting style with the sensing face flush with surrounding metal |
| **Non-flush (unshielded)** | Extended sensing field, needs free space around the head |

A commonly cited relationship for assured operating distance is $S_a \approx 0.81\,S_n$ [Inference: this is a general convention for the assured range under varied conditions; use the value in the specific datasheet].

Hysteresis is often expressed as a percentage of the sensing distance:

$$H(\%) = \frac{d_{release} - d_{operate}}{d_{operate}} \times 100$$

#### Inductive Proximity Sensors

Inductive sensors detect **metallic objects**. An internal oscillator drives a coil to produce a high-frequency electromagnetic field. A metal target entering the field induces eddy currents, which loads the oscillator and reduces its amplitude. A trigger circuit converts that change into a switching output.

```mermaid
flowchart LR
    A[Oscillator and coil] --> B[Field emitted from sensing face]
    B --> C{Metal target in field?}
    C -- Yes --> D[Eddy currents damp the oscillation]
    C -- No --> E[Oscillation amplitude normal]
    D --> F[Demodulator and trigger]
    E --> F
    F --> G[Output stage: PNP or NPN, NO or NC]
```

**Correction (reduction) factors**

The rated sensing distance applies to a standard target, typically mild steel. Other metals reduce the effective distance. Approximate multipliers (vary by manufacturer):

| Target material | Typical factor |
| --- | --- |
| Mild steel | 1.0 |
| Stainless steel | Approximately 0.6 to 0.9 |
| Brass | Approximately 0.3 to 0.5 |
| Aluminum | Approximately 0.3 to 0.45 |
| Copper | Approximately 0.2 to 0.4 |

Effective distance is:

$$S_{eff} = S_n \times f_{material}$$

Some sensors are marketed as **factor-1** types, which have nearly uniform sensing distance across metals.

**Example**

A sensor has $S_n = 8\ \text{mm}$ (steel). Target is aluminum with factor 0.4:

$$S_{eff} = 8 \times 0.4 = 3.2\ \text{mm}$$

**Output**

The sensor should be mounted so the aluminum target passes within roughly 3.2 mm, with a margin below that, for reliable detection.

**Mounting rules**

| Style | Rule |
| --- | --- |
| Flush (shielded) | Can be embedded in metal; shorter range |
| Non-flush (unshielded) | Keep clear metal away from the head per datasheet dimensions; longer range |
| Adjacent sensors | Maintain minimum spacing to avoid mutual interference |

#### Capacitive Proximity Sensors

Capacitive sensors detect **any material with a dielectric constant different from air**, including metals, plastics, liquids, wood, and granular products. The sensing face forms one plate of a capacitor. A target entering the field raises the capacitance, which changes the oscillator behavior and triggers the output.

| Property | Note |
| --- | --- |
| Targets | Metals, non-metals, liquids, powders |
| Range | Typically short (a few millimeters to about 25 mm or more) |
| Sensitivity adjustment | Often a potentiometer to tune for the target |
| Common uses | Level detection through container walls, bulk material sensing |
| Susceptibility | Moisture, dirt buildup, and dielectric changes can cause false triggers |

Capacitive sensing detects the **material**, so a sensor adjusted to sense a liquid through a plastic wall may also respond to residue on the wall. Sensitivity setting and cleanliness both matter.

#### Magnetic and Reed Sensors

| Type | Principle | Notes |
| --- | --- | --- |
| **Reed switch** | Glass-encapsulated ferromagnetic contacts close in a magnetic field | Simple, no power needed, but limited contact life and sensitive to shock |
| **Hall-effect sensor** | Solid-state device responding to magnetic field strength | No contacts, longer life, needs supply voltage |
| **Magnetoresistive (MR/GMR)** | Resistance changes with magnetic field | Common for cylinder position sensing |

Magnetic sensors are widely used with **pneumatic cylinders** that have a magnet embedded in the piston. The sensor mounts on the cylinder barrel and detects the piston through non-magnetic barrel materials such as aluminum. Nearby ferromagnetic material or strong external fields can disturb detection.

#### Photoelectric Sensors (Optical Proximity)

Photoelectric sensors detect objects using a light beam and are covered as optical proximity devices. The main modes are:

| Mode | Arrangement | Detects | Notes |
| --- | --- | --- | --- |
| **Through-beam** | Separate emitter and receiver | Beam interruption | Longest range, most reliable |
| **Retroreflective** | Emitter/receiver unit plus a reflector | Beam interruption | Polarized types reduce false triggers from shiny objects |
| **Diffuse (proximity)** | Emitter and receiver in one unit | Light reflected from the target | Sensing depends on color and surface reflectivity |
| **Background suppression** | Diffuse with a distance-based cutoff | Object within a fixed range | Less sensitive to background and target color |

Photoelectric sensors also specify **light-on** or **dark-on** operation, which determines whether the output activates when the receiver sees light or when the beam is blocked.

#### Ultrasonic Sensors (Distance-Threshold Use)

Ultrasonic sensors emit sound pulses and measure the echo. In discrete mode, they provide a switching output when an object lies within a taught distance window. They detect transparent and irregular objects reasonably well, but temperature, air currents, and soft or angled surfaces affect readings.

### Comparison of Discrete Sensor Types

| Aspect | Limit switch | Inductive | Capacitive | Magnetic (Hall/MR) | Photoelectric |
| --- | --- | --- | --- | --- | --- |
| Sensing | Contact | Non-contact | Non-contact | Non-contact | Non-contact |
| Target | Any solid | Metal | Nearly any material | Magnet (or ferrous target with bias magnet) | Opaque or reflective objects |
| Typical range | Contact only | Millimeters | Millimeters | Contact to millimeters | Millimeters to many meters |
| Switching speed | Low | High | Medium | High | Very high |
| Wear | Mechanical | None | None | None (reed has contact wear) | None |
| Environmental sensitivity | Contamination | Metal chips | Moisture, dust, residue | Nearby magnetic fields | Dirt on lens, ambient light |
| Relative cost | Low to moderate | Moderate | Moderate | Low to moderate | Moderate to high |

### Sensor Output and Electrical Types

#### Output Forms

| Output type | Description | Typical use |
| --- | --- | --- |
| Mechanical contact | NO/NC/changeover contacts | Limit switches, reed sensors |
| DC three-wire transistor (PNP/NPN) | +V, 0 V, signal | PLC DC inputs, most common for proximity sensors |
| DC four-wire | Adds a complementary output (NO and NC) | Flexible logic selection |
| DC two-wire | In series with the load; small residual current | Direct series connection |
| AC two-wire | Powered by the switched AC line | Line-voltage circuits |
| Relay output | Isolated contact | Mixed voltage interfaces |
| IO-Link | Digital communication plus switching | Parameterization and diagnostics |

#### Three-Wire DC Color Code

A widely used convention (verify against the datasheet, since it is not universal):

| Wire color | Function |
| --- | --- |
| Brown | +V supply (commonly 10 to 30 V DC) |
| Blue | 0 V (common) |
| Black | Switching output |
| White | Second output or function input (four-wire types) |

#### Two-Wire Sensor Considerations

Two-wire sensors draw a small **leakage (residual) current** while OFF and drop a small voltage while ON. With high-impedance PLC inputs, leakage current can be enough to hold an input ON.

| Symptom | Cause | Remedy |
| --- | --- | --- |
| Input stuck ON with sensor OFF | Leakage current through the sensor exceeds the input's OFF current | Add a bleeder (shunt) resistor across the input |
| Input never turns ON | Voltage drop plus low supply leaves too little voltage | Use a sensor with lower drop, or a different supply |

The bleeder resistor value follows from the input threshold:

$$R_{bleed} \le \frac{V_{OFF,max}}{I_{leak} - I_{OFF,max}}$$

where $V_{OFF,max}$ is the maximum voltage still recognized as OFF, $I_{leak}$ is the sensor's residual current, and $I_{OFF,max}$ is the input module's maximum OFF-state current. This is a first-order estimate; verify with the module datasheet.

### Wiring to a PLC

#### Example Wiring: PNP Proximity Sensor to Sinking Input

| Sensor wire | Connection |
| --- | --- |
| Brown (+V) | +24 V DC supply |
| Blue (0 V) | 0 V of the supply, which also ties to the input card common |
| Black (signal) | PLC input terminal |

When the sensor detects a target, the PNP output transistor connects the signal wire to +24 V, driving current into the sinking input and turning the input bit to 1.

#### Multiple Sensors on One Input Card

| Approach | Note |
| --- | --- |
| Share one 24 V supply | Ensure supply capacity covers total sensor and input current |
| Common at card level | Match card common convention to sensor type (all PNP or all NPN per group) |
| Series connection (AND logic) | Reduces available voltage; usually limited to a few sensors |
| Parallel connection (OR logic) | PNP outputs can be paralleled with diode isolation guidance from the manufacturer |

### Structured Text and Ladder Handling

#### Input Debouncing and Filtering

Mechanical contacts and noisy environments require filtering. Many input modules provide a configurable hardware filter time. Software filtering can be added:



```
// On-delay filter: sensor must be stable for 20 ms
DebounceOn(IN := RawSensor, PT := T#20ms);
FilteredSensor := DebounceOn.Q;
```

The filter delay adds to the detection latency, so it should be short relative to the fastest expected event.

#### Edge Detection and Counting

For part counting, count on the **rising edge** of the filtered signal:



```
PartEdge(CLK := FilteredSensor);
IF PartEdge.Q THEN
    PartCount := PartCount + 1;
END_IF;
```

#### Sensor Fault Detection for NO Sensors

An NO sensor cannot report its own failure. Add plausibility checks:



```
// Expect the cylinder to reach the extended sensor within 3 seconds of the extend command
ExtendTimer(IN := ExtendCmd AND NOT ExtendedSensor, PT := T#3s);
IF ExtendTimer.Q THEN
    Alarm_ExtendTimeout := TRUE;
END_IF;

// Both end-of-stroke sensors ON at once indicates a sensor or wiring fault
IF ExtendedSensor AND RetractedSensor THEN
    Alarm_SensorConflict := TRUE;
END_IF;
```

The timer and conflict logic illustrates common plausibility techniques and is not a substitute for safety-rated diagnostics.

### Detection Speed and Scan Time

A discrete input is sampled once per scan. A pulse shorter than the scan time may be missed.

For a target passing a sensor, the on-time is:

$$t_{on} = \frac{L_{target}}{v}$$

where $L_{target}$ is the length of the target along its travel and $v$ is its speed. To be reliably seen, the pulse should satisfy:

$$t_{on} > T_{scan} + T_{filter}$$

**Example**

A 10 mm wide target passes at 2 m/s:

$$t_{on} = \frac{0.010}{2.0} = 5\ \text{ms}$$

With a 10 ms scan and a 1 ms hardware filter, the pulse can be missed. Options include a faster periodic task, an input module with **interrupt or latch** capability, or a **high-speed counter input**.

**Output**

Pulses shorter than the scan time need hardware support (pulse-catch, interrupt inputs, or high-speed counters) for reliable detection.

**Key Points**

- Sensor switching frequency, module filter time, and PLC scan time all limit the highest detectable rate.
- Verify the sensor's maximum switching frequency at the actual target size and gap.

### Selection Guide

```mermaid
flowchart TD
    A[Need to detect presence or position] --> B{Target metal only?}
    B -- Yes --> C{Contact acceptable and speed low?}
    C -- Yes --> D[Limit switch]
    C -- No --> E[Inductive proximity sensor]
    B -- No --> F{Target has magnet, cylinder piston?}
    F -- Yes --> G[Magnetic or Hall/MR sensor]
    F -- No --> H{Detect through container wall or powder or liquid?}
    H -- Yes --> I[Capacitive sensor]
    H -- No --> J{Long range or fast?}
    J -- Yes --> K[Photoelectric sensor]
    J -- No --> L[Ultrasonic or diffuse photoelectric]
```

| Requirement | Suggested choice |
| --- | --- |
| Harsh, dirty, wet, with metal targets | Inductive |
| Heavy-duty contact position with high current capacity | Limit switch |
| Cylinder end-of-stroke | Magnetic (Hall or MR) |
| Detect liquid level through plastic wall | Capacitive |
| Long distance detection | Through-beam photoelectric |
| Clear plastic or glass bottles | Retroreflective (polarized) or ultrasonic |
| Safety guard interlock | Safety-rated interlock switch, not a standard sensor |

### Installation and Maintenance

| Task | Practice |
| --- | --- |
| Mounting | Rigid bracket; prevent vibration from shifting the trip point |
| Alignment | Center the target on the sensing face, keep within the assured distance |
| Limit switch overtravel | Keep actuator travel within rated overtravel |
| Metal-free zone (non-flush) | Follow the datasheet clear-zone dimensions |
| Cable routing | Separate signal cables from motor and VFD power cables; use shielded cable in noisy areas |
| Ingress protection | Select an IP rating matched to washdown, dust, or immersion conditions |
| Indicator LED | Use it during commissioning to check switching without the PLC |
| Periodic inspection | Check for loose mounts, damaged cables, contamination, and worn actuators |
| Spares | Stock common sensor types to reduce downtime |

### Common Faults and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| No detection | Target beyond $S_a$, wrong material factor, power missing | Check gap, material, supply voltage, LED |
| Intermittent detection | Loose mount, marginal gap, dirty lens or face | Re-align, clean, reduce gap |
| Input ON without target | Two-wire leakage, metal buildup, capacitive residue | Bleeder resistor, clean, adjust sensitivity |
| Wrong logic polarity | NPN/PNP mismatch or NO/NC mixed up | Verify wiring type and contact configuration |
| Chattering | Vibration, marginal position near hysteresis edge, bounce | Reposition, add filtering |
| Nuisance trips near VFDs | Electrical noise | Shielded cable, separate routing, proper grounding |
| Missed fast parts | Scan time too slow | Use interrupt, latch, or high-speed inputs |
| Early failure of limit switch | Overtravel or side loading | Remount, use a suitable actuator |

### Safety and Reliability Notes

- Standard limit switches and proximity sensors are **not** safety devices. Guard interlocks, emergency stops, and other safety functions require safety-rated components (such as positive-opening contacts or safety sensors) and safety-rated logic, chosen and validated per applicable standards.
- Lockout and isolate energy sources before replacing or adjusting sensors on moving equipment.
- Prefer fail-safe wiring (NC) for functions where a wiring fault must lead to a safe state.
- Use only the voltage, current, and environmental ratings on the datasheet. Actual performance depends on target, temperature, mounting, and electrical noise; verify by testing on the installed system.

**Conclusion**

Limit switches and proximity sensors convert physical conditions into binary PLC input states. Limit switches use direct mechanical contact and offer robust, simple operation with limited life and speed. Proximity sensors detect objects without contact, using inductive, capacitive, magnetic, or optical principles, with long service life and fast switching. Correct application requires matching the sensing principle to the target material and environment, respecting sensing-distance and mounting rules, wiring the output type (PNP or NPN, NO or NC) properly to the input card, filtering and diagnosing the signal in the PLC program, and using safety-rated devices for protective functions.

**Related Topics**

- Photoelectric sensors: through-beam, retroreflective, and diffuse modes in detail
- Analog sensors and signal conditioning (4–20 mA, 0–10 V)
- IO-Link smart sensors and diagnostics
- Discrete input and output module specifications, and sinking versus sourcing wiring
- Safety interlock switches, light curtains, and safety relays
- High-speed counters, encoders, and interrupt inputs
- Pneumatic cylinder position sensing
- Electrical noise, grounding, and shielding for field wiring