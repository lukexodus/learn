## Position and Displacement Sensors


### Overview

A **position sensor** reports where an object is relative to a reference. A **displacement sensor** reports how far the object has moved from a reference point. In PLC-based automation these sensors close the loop on motion and machine state. Typical uses include:

- Cylinder and actuator stroke feedback
- Part presence and positioning on fixtures and conveyors
- Valve and damper position feedback
- Servo and stepper axis feedback
- Material thickness, gap, and height gauging
- Crane, lift, and gate position
- Web edge guiding and tension-roller (dancer) position

Position information can be **binary** (a limit switch tripped), **analog** (a continuous voltage or current proportional to position), or **digital** (an encoded numeric value over a fieldbus or high-speed counter input). The choice drives the PLC interface, the achievable resolution, and cost.

### Classification

| Criterion | Categories |
| --- | --- |
| Motion type | Linear, rotary, angular |
| Output type | Discrete (on/off), analog (4–20 mA, 0–10 V), pulse train (incremental), digital word (SSI, BiSS, fieldbus) |
| Reference | **Absolute** (position known at power-up) or **incremental** (position counted from a reference) |
| Contact | Contact (limit switch, potentiometer, LVDT with core attached) or non-contact (proximity, laser, ultrasonic, magnetostrictive) |
| Range | Proximity (millimeters), short-stroke (tens of mm), long-stroke (meters) |

```mermaid
flowchart TD
    A["Position / Displacement Sensors"] --> B["Discrete"]
    A --> C["Analog"]
    A --> D["Digital / Encoded"]
    B --> B1["Mechanical limit switch"]
    B --> B2["Inductive / capacitive / magnetic proximity"]
    B --> B3["Photoelectric / reed switch"]
    C --> C1["Potentiometer"]
    C --> C2["LVDT / RVDT"]
    C --> C3["Magnetostrictive"]
    C --> C4["Laser triangulation / ultrasonic / eddy current"]
    D --> D1["Incremental encoder"]
    D --> D2["Absolute encoder"]
    D --> D3["Linear scales / magnetic tape"]
```

### Discrete Position Sensors

#### Mechanical Limit Switches

A lever, plunger, or roller actuator physically operates a snap-action contact. They are rugged, inexpensive, and tolerate high currents, but they wear, bounce, and need adjustment.

- Use the normally closed (NC) contact for safety-related or fail-safe detection so a broken wire produces a fault state.
- Debounce in hardware or with a short on-delay in software.
- For personnel safety, use safety-rated interlock switches with positive-opening contacts, not standard limit switches.

#### Inductive Proximity Sensors

An oscillator drives a coil to produce a high-frequency magnetic field. A metal target entering the field causes eddy-current losses that reduce oscillation amplitude, and the trigger circuit switches the output.

- **Rated sensing distance ($S_n$)** is the nominal range, typically 1 to 40 mm depending on diameter and shielding.
- **Reduction factor** depends on target material. Typical approximate values relative to mild steel (1.0): stainless steel about 0.7 to 0.9, brass about 0.4 to 0.5, aluminum about 0.3 to 0.45, copper about 0.25 to 0.4 [values vary by manufacturer; consult the datasheet].
- **Shielded (flush)** types can be mounted flush in metal; **unshielded (non-flush)** types have longer range but need free space around the face.
- **Factor-1 sensors** have nearly equal range for all metals.

The practical operating distance should stay within the assured range:

$$S_a = 0.81 \cdot S_n \cdot k_{material}$$

where $k_{material}$ is the reduction factor and 0.81 reflects the IEC 60947-5-2 assured operating distance of 0 to 81% of $S_n$ (before material factor).

**Example**: A shielded sensor with $S_n = 8$ mm detecting aluminum with $k = 0.4$:

$$S_a = 0.81 \times 8 \times 0.4 \approx 2.6\ \text{mm}$$

Mount the sensor so the target passes well within 2.6 mm.

#### Capacitive Proximity Sensors

These sense changes in capacitance caused by any material with a dielectric constant different from air, including liquids, powders, plastics, and wood. They suit level detection through non-metallic walls. Sensitivity is adjustable, but humidity and buildup can cause false triggering.

#### Magnetic and Reed Sensors

A magnet on a moving element (for example a pneumatic cylinder piston) operates a reed contact or a Hall-effect/magnetoresistive element. Cylinder-mounted sensors are compact and common for end-of-stroke detection. Hall and GMR types avoid contact wear and bounce.

#### Photoelectric Sensors as Position Detectors

Through-beam, retro-reflective, and diffuse photoelectric sensors detect an object breaking or reflecting a light beam. Background-suppression types use triangulation to ignore objects beyond a set distance, which helps position detection against varied backgrounds.

#### Discrete Sensor Wiring and PLC Interface

| Output Type | Description | PLC Input Match |
| --- | --- | --- |
| PNP (sourcing) | Output switches +24 V to the load | Sinking input (common in Europe and Asia) |
| NPN (sinking) | Output switches 0 V to the load | Sourcing input (common in some US/Japan equipment) |
| 2-wire | In series with the load; leaks small current when off | Watch leakage current against input threshold |
| 3-wire | Separate +24 V, 0 V, signal | Standard |
| NAMUR | Two-wire passive, current changes with state | Requires isolator for hazardous areas |
| IO-Link | Digital communication plus switching mode | IO-Link master |

Check that the sensor's off-state leakage current is below the PLC input's maximum off-state current, or add a bleeder resistor.

### Analog Position and Displacement Sensors

#### Potentiometric Sensors

A wiper slides over a resistive element and forms a voltage divider:

$$V_{out} = V_{ref} \cdot \frac{x}{L}$$

where $x$ is wiper travel and $L$ is the full stroke. They are low cost and simple, but the contact wears, and resolution and life are limited. Typically used for low-cycle applications such as valve position feedback and operator-adjusted settings.

#### LVDT (Linear Variable Differential Transformer)

An LVDT has one primary coil and two secondary coils wound symmetrically on a tube. A movable ferromagnetic core couples the primary to the secondaries. The secondaries are connected in series opposition, so the differential voltage is:

$$V_{out} = V_{S1} - V_{S2}$$

- At the **null position** (core centered), $V_{out} \approx 0$.
- Moving the core produces an output whose **amplitude** is proportional to displacement and whose **phase** (relative to the excitation) indicates direction.

Advantages: no contact between core and coils (essentially infinite mechanical life, frictionless), high resolution, ruggedness, tolerance to harsh environments. **RVDT** is the rotary equivalent (limited angular range, typically ±40°).

Most industrial LVDTs include on-board electronics (a DC-LVDT) that provide a 0–10 V or 4–20 mA output. AC-LVDTs need an external signal conditioner.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 300" width="620" height="300" role="img">
<title>LVDT Construction and Output (svg_diagram)</title>
<text x="310" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">LVDT Construction and Output (svg_diagram)</text>
<rect x="150" y="90" width="320" height="110" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="200" y="100" width="40" height="90" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<rect x="290" y="100" width="40" height="90" fill="#cfd8e8" stroke="#333" stroke-width="1.5" />
<rect x="380" y="100" width="40" height="90" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<rect x="215" y="135" width="190" height="20" fill="#9aa5b8" stroke="#333" stroke-width="1.5" />
<line x1="405" y1="145" x2="560" y2="145" stroke="currentColor" stroke-width="3" />
<g font-family="sans-serif" font-size="12" fill="currentColor">
<text x="220" y="84" text-anchor="middle">Secondary S1</text>
<text x="310" y="84" text-anchor="middle">Primary</text>
<text x="400" y="84" text-anchor="middle">Secondary S2</text>
<text x="310" y="124" text-anchor="middle" font-size="11">Core</text>
<text x="560" y="130" text-anchor="end">Push rod</text>
<text x="310" y="226" text-anchor="middle">Excitation (AC) to primary; S1 and S2 in series opposition</text>
<text x="310" y="246" text-anchor="middle">Core centered: Vout = 0 | Core displaced: |Vout| rises linearly, phase shows direction</text>
<text x="310" y="270" text-anchor="middle" font-size="11">Linear only within the rated stroke range</text>
</g>
</svg>

#### Magnetostrictive Linear Transducers

A magnetostrictive sensor has a waveguide inside a rod and a permanent magnet attached to the moving element. A current pulse sent down the waveguide interacts with the magnet's field and generates a torsional strain pulse that travels back to the sensing head. The position is determined by the time of flight:

$$x = v_{wave} \cdot \frac{t}{2}$$

where $v_{wave}$ is the sound propagation speed in the waveguide (on the order of 2800 m/s in typical waveguide alloys [material-dependent]). Because the magnet does not touch the rod, the sensor has no wear, offers absolute position output, and can measure multiple magnets (for example float-based level plus interface). Typical output options: 4–20 mA, 0–10 V, SSI, CANopen, PROFINET, EtherNet/IP, IO-Link, or start/stop pulses. They are widely used in hydraulic cylinders, injection molding, and tank level.

#### Laser Triangulation and Confocal Sensors

A laser spot is projected onto a target and imaged onto a position-sensitive detector or CMOS array at an angle. As the target distance changes, the imaged spot shifts and the sensor computes distance.

- Range: typically from a few millimeters to hundreds of millimeters
- Resolution: down to micrometers for precision models
- Used for thickness, height, warpage, and gap measurement
- Surface color, reflectivity, and angle influence results

Time-of-flight (ToF) and phase-shift laser sensors measure longer distances (meters to hundreds of meters) with millimeter-level accuracy.

#### Ultrasonic Sensors

An ultrasonic transducer emits a sound burst and measures the echo time:

$$d = \frac{c \cdot t}{2}, \qquad c \approx 331.3 + 0.606\,T\ \text{(m/s, T in °C)}$$

The speed of sound changes with temperature, so most sensors include temperature compensation. They work with transparent and varying-color targets, but soft or angled surfaces can absorb or deflect the echo, and they have a dead zone near the face.

**Example**: An echo returns after 5.8 ms at 20 °C:

$$c = 331.3 + 0.606 \times 20 = 343.4\ \text{m/s}$$



$$d = \frac{343.4 \times 0.0058}{2} \approx 0.996\ \text{m}$$

#### Eddy Current (Inductive) Displacement Sensors

High-frequency eddy-current probes measure the gap to a conductive target at sub-micrometer resolution and high bandwidth. Common for shaft vibration, runout, and thin-film thickness. Calibration is specific to target material.

#### Capacitive Displacement Sensors

Measure the change in capacitance of a plate pair as the gap changes. They provide extremely high resolution over very short ranges and work with conductive targets.

#### Linear Position Sensors with Hall Effect or Inductive Technology

Compact non-contact linear sensors use a Hall array or inductive coupling to give absolute position over short strokes. They are common in valve actuators and small cylinders.

### Encoders

#### Incremental Encoders

An optical disk (or magnetic wheel) with evenly spaced marks generates pulses in two channels, **A** and **B**, offset by 90° (quadrature), plus an optional **Z** (index) pulse once per revolution.

- Direction is determined from which channel leads.
- With 4× decoding, each full A/B cycle yields four counts:

$$\text{counts per rev} = 4 \times PPR$$

**Resolution example**: A 1000 PPR encoder with 4× decoding on a leadscrew with 5 mm pitch:

$$\text{counts per rev} = 4000, \qquad \text{resolution} = \frac{5\ \text{mm}}{4000} = 0.00125\ \text{mm}$$

Position:

$$x = \frac{N_{counts}}{4 \cdot PPR} \cdot p$$

where $p$ is the leadscrew pitch (mm per revolution).

**Maximum pulse frequency**: A 1000 PPR encoder at 3000 RPM produces:

$$f = \frac{1000 \times 3000}{60} = 50\ \text{kHz (per channel)}$$

The PLC high-speed counter input must support at least this frequency, and with 4× decoding the internal count rate is $4 \times 50 = 200$ kHz. Verify the counter's rated maximum.

**Output types**:

| Type | Description | Notes |
| --- | --- | --- |
| HTL/push-pull | 10–30 V push-pull outputs | Good noise immunity for longer cables in 24 V systems |
| TTL/RS-422 (differential) | 5 V differential line drivers | Best noise immunity, long cable runs |
| Open collector (NPN/PNP) | Simple outputs needing pull-up/down | Slower edges, shorter cables |
| Sin/cos 1 Vpp | Analog sinusoidal signals | Allows interpolation to high resolution in the controller |

Incremental encoders lose position on power loss or missed counts, so they need a **homing** (referencing) routine, usually with a reference switch plus the Z pulse.

#### Absolute Encoders

Each position has a unique digital code, so the position is known immediately at power-up.

- **Single-turn**: unique codes within one revolution (for example 12 to 18 bits)
- **Multi-turn**: adds counting of revolutions via gear train or electronic (energy-harvesting) counters
- **Interfaces**: SSI, BiSS-C, EnDat, parallel, CANopen, PROFIBUS, PROFINET, EtherNet/IP, IO-Link, analog

Absolute resolution:

$$\text{resolution} = \frac{360°}{2^{n}}$$

**Example**: A 13-bit single-turn encoder gives $360 / 8192 \approx 0.044°$ per step. A 13-bit single-turn plus 12-bit multi-turn encoder spans $2^{12} = 4096$ revolutions with $2^{25}$ total unique positions.

Absolute encoders often use **Gray code** internally so only one bit changes between adjacent positions, preventing large transient errors during transitions.

#### Linear Encoders and Scales

Glass-scale or magnetic-tape linear encoders deliver the same quadrature or absolute outputs directly along a linear axis. They bypass leadscrew, belt, and gearbox backlash, giving direct measurement of actual position.

### Comparison of Technologies

| Technology | Typical Range | Resolution | Absolute? | Contact? | Environment | Typical Cost |
| --- | --- | --- | --- | --- | --- | --- |
| Limit switch | Binary | N/A | N/A | Yes | Rugged | Low |
| Inductive proximity | 1–40 mm | Switching point | N/A | No | Dirt, oil, water | Low |
| Magnetic reed/Hall | Binary | N/A | N/A | No | Cylinder mounting | Low |
| Potentiometer | mm to m | Moderate | Yes | Yes | Wear-limited | Low |
| LVDT | ±1 mm to ±500 mm | Very high | Yes | No (core) | Harsh, high temp, pressure | Medium |
| Magnetostrictive | 25 mm to 20+ m | High | Yes | No | Hydraulic, outdoor | Medium–High |
| Laser triangulation | mm to ~1 m | µm | Yes | No | Clean, optical access | Medium–High |
| Ultrasonic | cm to ~10 m | mm | Yes | No | Dusty, wet | Low–Medium |
| Eddy current | µm to mm | nm to µm | Yes | No | Industrial, oil-tolerant | Medium–High |
| Incremental encoder | Unlimited | Very high | No | Optional | Varied | Low–Medium |
| Absolute encoder | Revolutions or stroke | High | Yes | Optional | Varied | Medium–High |

### Selecting a Sensor

1. **Define the quantity**: presence, end-of-travel, continuous position, or velocity derived from position.
2. **Define range and resolution**: required stroke, repeatability, and accuracy.
3. **Decide absolute vs incremental**: absolute avoids homing after power loss or E-stop; incremental is cheaper and faster for high-speed rotary feedback.
4. **Consider environment**: temperature, shock, vibration, washdown (IP65/IP67/IP69K), hazardous area (ATEX/IECEx), coolants, metal chips, magnetic fields.
5. **Check mechanical fit**: mounting, alignment tolerance, shaft loading, and stroke-to-body ratio.
6. **Choose the interface**: discrete input, analog input, high-speed counter, SSI/BiSS, fieldbus, or IO-Link.
7. **Match the PLC capability**: input type, counter speed, analog resolution, and update time.
8. **Plan for safety**: if the position signal is safety-relevant, use certified sensors and architectures (for example dual-channel, SIL/PL-rated encoders).

### PLC Interfacing

#### Digital Inputs

Wire PNP/NPN sensors to match the input card. Use input filters to suppress contact bounce (commonly 1 to 10 ms) but remember that filtering delays detection. For fast events, use interrupt-capable or high-speed inputs.

#### Analog Inputs and Scaling

A 4–20 mA signal scales linearly to engineering units:

$$x = x_{min} + \frac{I - 4}{16}\,(x_{max} - x_{min})$$

**Example**: A magnetostrictive sensor spans 0–500 mm over 4–20 mA. At 12 mA:

$$x = 0 + \frac{12 - 4}{16} \times 500 = 250\ \text{mm}$$

For 16-bit raw scaling with a range of 0 to 27648 counts (a common Siemens-style normalized range), the scaling uses the raw range from the module manual. Always confirm the raw count range for the specific module.

A 4–20 mA live-zero signal also allows wire-break detection: a reading well below 4 mA (for example below 3.6 mA, per NAMUR NE43 conventions) indicates a fault.

#### High-Speed Counters and Encoder Inputs

PLC high-speed counter (HSC) modules count quadrature pulses in hardware. Typical configuration parameters:

- Counting mode (A/B quadrature 1×, 2×, 4×, or pulse + direction)
- Input filter time and maximum frequency
- Preset/reset on Z pulse or reference switch
- Compare values with hardware outputs for fast cutoffs
- Latching/capture of position on external events

#### Fieldbus and Serial Interfaces

SSI and BiSS use a clocked serial protocol: the controller supplies a clock, and the encoder shifts out the position word. Cable length limits the clock rate. Industrial Ethernet encoders and IO-Link sensors report position values as process data, along with diagnostics (for example signal quality, temperature, error codes).

### PLC Programming Examples

The examples use IEC 61131-3 Structured Text.

#### Analog Position Scaling with Fault Detection

```iecst
FUNCTION_BLOCK FB_PosScale
VAR_INPUT
    RawIn     : INT;    // Raw counts from analog input
    RawMin    : INT;    // Raw counts at lower range (e.g., 0)
    RawMax    : INT;    // Raw counts at upper range (e.g., 27648)
    EngMin    : REAL;   // Engineering units at RawMin (mm)
    EngMax    : REAL;   // Engineering units at RawMax (mm)
    FaultLow  : INT;    // Raw below this indicates wire break
    FaultHigh : INT;    // Raw above this indicates overrange
END_VAR
VAR_OUTPUT
    Position  : REAL;
    Fault     : BOOL;
END_VAR

Fault := (RawIn < FaultLow) OR (RawIn > FaultHigh) OR (RawMax = RawMin);

IF NOT Fault THEN
    Position := EngMin + (INT_TO_REAL(RawIn - RawMin) / INT_TO_REAL(RawMax - RawMin))
                * (EngMax - EngMin);
END_IF;
END_FUNCTION_BLOCK
```

#### Incremental Encoder Position with Homing

The following converts a hardware counter value to a position in millimeters, with homing against a reference switch and offset. Counter access syntax is platform-specific, so the counter value is passed as an input.

```iecst
FUNCTION_BLOCK FB_EncoderAxis
VAR_INPUT
    CounterValue : DINT;    // Hardware counter value
    CountsPerRev : REAL;    // 4 x PPR
    MmPerRev     : REAL;    // Leadscrew pitch or roller circumference
    HomeSwitch   : BOOL;    // Reference switch input
    HomeCmd      : BOOL;    // Start homing (rising edge)
    HomeOffset   : REAL;    // Position value assigned at reference (mm)
    SoftLimitMin : REAL;
    SoftLimitMax : REAL;
END_VAR
VAR_OUTPUT
    Position     : REAL;    // mm
    Homed        : BOOL;
    HomeRequest  : BOOL;    // Output asking drive to move toward the switch
    InLimits     : BOOL;
END_VAR
VAR
    rHome     : R_TRIG;
    rSwitch   : R_TRIG;
    HomingAct : BOOL;
    CountsAtRef : DINT;
END_VAR

rHome(CLK := HomeCmd);
rSwitch(CLK := HomeSwitch);

IF rHome.Q THEN
    HomingAct := TRUE;
    Homed := FALSE;
END_IF;

HomeRequest := HomingAct;

IF HomingAct AND rSwitch.Q THEN
    CountsAtRef := CounterValue;   // Latch counts at reference edge
    Homed := TRUE;
    HomingAct := FALSE;
END_IF;

IF Homed THEN
    Position := DINT_TO_REAL(CounterValue - CountsAtRef) / CountsPerRev * MmPerRev
                + HomeOffset;
ELSE
    Position := 0.0;
END_IF;

InLimits := Homed AND (Position >= SoftLimitMin) AND (Position <= SoftLimitMax);
END_FUNCTION_BLOCK
```

[Behavior note: a PLC scan-based latch of the counter on a switch edge introduces position error proportional to scan time and speed. For accurate referencing, use the module's hardware capture or an interrupt input, and home at low speed.]

#### Cylinder End-of-Stroke Monitoring

```iecst
FUNCTION_BLOCK FB_CylinderMonitor
VAR_INPUT
    ExtendCmd   : BOOL;
    RetractCmd  : BOOL;
    SensorExt   : BOOL;   // Extended position sensor
    SensorRet   : BOOL;   // Retracted position sensor
    TravelTime  : TIME;   // Allowed travel time
END_VAR
VAR_OUTPUT
    IsExtended  : BOOL;
    IsRetracted : BOOL;
    TravelFault : BOOL;
    SensorFault : BOOL;
END_VAR
VAR
    tonExt : TON;
    tonRet : TON;
END_VAR

IsExtended  := SensorExt AND NOT SensorRet;
IsRetracted := SensorRet AND NOT SensorExt;
SensorFault := SensorExt AND SensorRet;   // Both active is physically impossible

tonExt(IN := ExtendCmd  AND NOT SensorExt, PT := TravelTime);
tonRet(IN := RetractCmd AND NOT SensorRet, PT := TravelTime);

TravelFault := tonExt.Q OR tonRet.Q;
END_FUNCTION_BLOCK
```

#### Position-Based Sequence

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Homing: Power-up / Home command
    Homing --> Ready: Reference found, position valid
    Ready --> MoveToPick: Start cycle
    MoveToPick --> Dwell: Position reached within tolerance
    Dwell --> MoveToPlace: Timer elapsed
    MoveToPlace --> Ready: Position reached within tolerance
    MoveToPick --> Fault: Timeout or limit exceeded
    MoveToPlace --> Fault: Timeout or limit exceeded
    Fault --> Idle: Reset
```

**Output** (illustrative scaling results for a 0–500 mm sensor on a 0–27648 raw range):

| Raw Counts | Position (mm) |
| --- | --- |
| 0 | 0.0 |
| 6912 | 125.0 |
| 13824 | 250.0 |
| 20736 | 375.0 |
| 27648 | 500.0 |

### Accuracy, Resolution, and Repeatability

These terms are often confused:

| Term | Definition |
| --- | --- |
| **Resolution** | Smallest change the sensor or its interface can distinguish |
| **Accuracy** | Closeness of the reported value to the true value |
| **Repeatability** | Variation when approaching the same position repeatedly under the same conditions |
| **Linearity** | Deviation of the output from a best-fit straight line |
| **Hysteresis** | Difference in reading when approaching a point from opposite directions |
| **Bandwidth/update rate** | How fast the output follows position changes |

High resolution does not imply high accuracy. A 24-bit encoder mounted on a flexible coupling with backlash gives precise counts of the encoder shaft but not of the load.

PLC analog input resolution matters. A 12-bit input covering 0–500 mm gives:

$$\frac{500\ \text{mm}}{4096} \approx 0.12\ \text{mm per count}$$

whereas a sensor with a digital interface (SSI or fieldbus) can deliver the sensor's native resolution without AD/DA loss.

### Installation Practices

- **Alignment**: Observe the manufacturer's tolerance for axial and radial misalignment. Use flexible couplings for encoders to absorb shaft misalignment without stressing bearings.
- **Mounting rigidity**: Vibration of the sensor bracket appears as measured motion.
- **Cable routing**: Keep encoder and analog cables away from VFD output cables and power conductors. Use shielded twisted-pair cable with the shield grounded per the manufacturer's recommendation (commonly at the controller end, or both ends for HF noise with equipotential bonding).
- **Differential signals**: Use RS-422/HTL-differential outputs on long runs.
- **Target material and size**: Inductive and eddy-current sensors depend on target material, thickness, and surface area.
- **Mutual interference**: Observe minimum spacing between adjacent proximity or ultrasonic sensors, or use synchronization features.
- **Temperature effects**: Allow for thermal drift in long linear sensors and in the mounting structure.
- **Mechanical protection**: Shield sensors from impact, chips, and coolant spray.
- **Magnet orientation and spacing**: Respect the specified air gap and polarity for magnetic sensors.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Position jumps or counts erratic | EMI, loose connector, poor shield, ground loop | Check shield termination, cable routing, scope the signals |
| Encoder count drifts over time | Missed pulses at high speed, slipping coupling, filter too slow | Verify counter max frequency, inspect coupling, check Z-pulse alignment |
| Position wrong after power cycle | Incremental encoder not rehomed, battery-backed multi-turn failed | Re-run homing, check multi-turn battery or energy-harvesting status |
| Analog reading stuck at zero or max | Open or shorted loop, wrong wiring, no supply | Measure loop current, supply voltage, confirm range configuration |
| Proximity sensor intermittent | Target outside assured distance, material factor, buildup, temperature | Reduce gap, confirm sensor type for the material, clean face |
| Ultrasonic reading unstable | Angled or soft target, air turbulence, temperature gradient, dead-zone violation | Re-aim, adjust target, check minimum distance |
| Laser reading noisy | Reflectivity change, ambient light, dirty window | Adjust exposure or filter settings, clean optics |
| LVDT output nonlinear near ends | Core beyond linear range | Check mechanical stops and core position |
| Magnetostrictive sensor dropouts | Magnet misalignment or wrong magnet type, electrical noise | Check magnet gap and orientation, inspect grounding |
| Wrong direction of count | A/B channels swapped | Swap A and B or invert direction in the counter configuration |

### Safety Considerations

- Standard position sensors are not safety devices. Use certified safety sensors (for example SIL- or PL-rated encoders, safety limit switches, or safe-position sensors with dual-channel diagnostics) where a failure could injure people.
- Use positive-mode, forced-guided contacts for guard interlocks.
- Implement software limits and hardware limit switches independently so a failed encoder cannot drive the axis into a hard stop.
- Include plausibility checks, such as comparing two independent position sources, before acting on position data.
- Validate behavior during loss of power, wire break, and sensor failure. Behavior varies by sensor design and PLC configuration, so verify against manufacturer documentation.

**Key Points**

- Position sensors can be discrete (switches and proximity), analog (potentiometer, LVDT, magnetostrictive, laser, ultrasonic), or digital (incremental and absolute encoders).
- Absolute sensors retain position through power loss; incremental sensors require homing.
- Incremental encoder resolution is $4 \times PPR$ counts per revolution with quadrature decoding, and the PLC counter must handle the resulting pulse rate.
- LVDTs and magnetostrictive sensors give frictionless, wear-free absolute measurement suited to harsh environments.
- Match sensor output type (PNP/NPN, analog range, counter input, fieldbus) to the PLC interface.
- Resolution, accuracy, and repeatability are different properties; the mechanical coupling often limits the true accuracy.
- Provide wire-break detection, plausibility checks, and independent hardware limits.
- Use certified safety-rated devices where position feedback supports a safety function.

**Related Topics**

- Proximity and photoelectric sensor selection
- High-speed counter configuration and interrupts
- Motion control: servo and stepper axis feedback
- Industrial encoder protocols (SSI, BiSS, EnDat, IO-Link)
- Analog signal conditioning and 4–20 mA loop diagnostics
- Machine vision for position and alignment
- Functional safety for position monitoring (SIL, PL, safe limited position)
- Linear actuators, pneumatic cylinder feedback, and valve positioners
- Sensor noise, grounding, and EMC practices