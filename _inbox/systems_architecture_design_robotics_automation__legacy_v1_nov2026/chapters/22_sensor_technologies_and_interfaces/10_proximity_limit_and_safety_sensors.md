## Proximity, Limit and Safety Sensors


### Introduction and Scope

Proximity, limit and safety sensors detect the presence, position, or approach of objects and people without needing a continuous measurement. They produce discrete or low-resolution outputs: "target present", "axis at end of travel", "person in hazard zone". In robotics and automation architectures they form the lowest layer of machine awareness. They are cheap, fast, and deterministic, and they often sit in the signal path of protective functions.

Three roles share the same physical technologies but have very different engineering requirements:

| Role | Question answered | Typical consequence of failure | Governing discipline |
| --- | --- | --- | --- |
| Proximity (presence) sensing | Is a part, tool, or object there? | Process defect, jam, scrap | Application engineering |
| Limit sensing | Has an axis reached a boundary or reference? | Crash into a hard stop, loss of position reference | Motion-control design |
| Safety sensing | Is a person or hazard in a danger zone? | Injury or death | Functional safety (risk assessment, certified devices, safety standards) |

A sensor that works well for presence detection must not be assumed suitable for a safety function. Safety functions require certified devices, redundancy, diagnostics, and a documented risk assessment.

### Sensor Taxonomy

```mermaid
flowchart TD
    A["Proximity, Limit and Safety Sensors"] --> B["Proximity sensors"]
    A --> C["Limit sensors"]
    A --> D["Safety sensors"]
    B --> B1["Inductive"]
    B --> B2["Capacitive"]
    B --> B3["Photoelectric"]
    B --> B4["Ultrasonic"]
    B --> B5["Magnetic: reed, Hall, GMR"]
    B --> B6["Optical ToF and radar"]
    C --> C1["Mechanical limit switches"]
    C --> C2["Non-contact limit: inductive, Hall, slot optical"]
    C --> C3["Home and index references"]
    D --> D1["Light curtains"]
    D --> D2["Safety laser scanners"]
    D --> D3["Interlock switches"]
    D --> D4["Safety mats and edges"]
    D --> D5["Enabling devices and E-stops"]
    D --> D6["Safety radar and 3D safety cameras"]
```

### Proximity Sensing Principles

#### Inductive Sensors

An inductive proximity sensor contains an LC oscillator whose coil produces a high-frequency magnetic field (typically in the 100 kHz to 1 MHz range) at the sensing face. When a conductive target enters the field, eddy currents are induced in it. These losses damp the oscillator amplitude (or shift its frequency), and a trigger stage converts the change into a switching output.

**Key characteristics**

- Detects metals only. Ferromagnetic steel gives the longest range.
- Typical nominal sensing distances $S_n$ are about 1 to 15 mm for standard cylindrical bodies, and up to roughly 40 mm or more for large housings and extended-range types. Exact values depend on the manufacturer.
- **Shielded (flush)** versions embed the coil in a metal collar. They can be mounted flush in metal but have a shorter range. **Unshielded (non-flush)** versions have a longer range but need free space around the head.
- Typical M12/M18/M30 ranges: M12 about 2 mm flush and 4 mm non-flush; M18 about 5 mm flush and 8 mm non-flush; M30 about 10 mm flush and 15 mm non-flush. These are vendor-dependent.
- Switching frequency is typically 100 Hz to several kHz, which suits fast gear-tooth or cam detection.

**Material correction factors (typical, vendor-dependent)**

| Target material | Approximate factor applied to $S_n$ |
| --- | --- |
| Mild steel (St37) | 1.0 |
| Stainless steel | 0.6 to 0.9 |
| Brass | 0.35 to 0.5 |
| Aluminum | 0.3 to 0.45 |
| Copper | 0.25 to 0.4 |

"Factor 1" inductive sensors are designed to give the same range for all metals. They are preferable in mixed-material workcells.

**Example:** A flush M18 sensor with $S_n = 5$ mm detects a stainless target with factor 0.8. The effective $S_n$ is about 4 mm. Design must use the assured operating distance (see the operating-distance section), so the practical mounting gap would be about 2.5 to 3 mm or less.

#### Capacitive Sensors

A capacitive sensor measures changes in the capacitance between an active electrode and a ground reference, formed by the sensor face and its surroundings. A target changes the effective dielectric constant of the sensing volume:

$$C = \frac{\varepsilon_0 \varepsilon_r A}{d}$$

where $\varepsilon_0$ is the vacuum permittivity, $\varepsilon_r$ the relative permittivity of the medium or target, $A$ the effective electrode area, and $d$ the separation.

- It detects metals and non-metals (plastics, glass, liquids, granulates, wood). Materials with high $\varepsilon_r$ (water about 80) are detected at longer range than low-$\varepsilon_r$ materials (dry plastic about 2 to 4).
- Typical range is about 2 to 30 mm. A sensitivity potentiometer or teach function is usually provided.
- It is sensitive to humidity, buildup, and conductive contamination, so a foam or residue layer can cause false triggering.
- Common uses are level detection through non-metallic container walls and detecting plastic parts or packaging.
- Capacitive proximity "skins" on collaborative robot surfaces use the same physics to sense an approaching human body before contact.

#### Photoelectric Sensors

Photoelectric sensors pair an emitter (LED, red, infrared, or laser diode) with a receiver (photodiode or phototransistor). The main modes are:

| Mode | Arrangement | Typical range class | Notes |
| --- | --- | --- | --- |
| Through-beam | Emitter and receiver face each other | Longest (meters to tens of meters; laser types longer) | Highest excess gain and the most robust. Detects opaque objects regardless of color or reflectivity. |
| Retro-reflective | Emitter and receiver in one housing, with a reflector opposite | Meters | Polarized filters avoid false detection of shiny targets. |
| Diffuse (proximity) | Light reflects from the target to the receiver | Tens of mm to about 1 to 2 m | Depends on target color and reflectivity. |
| Background suppression (BGS) | Triangulation or ToF evaluates the angle or time of the return | Adjustable cutoff | Ignores objects beyond the set distance. |
| Foreground suppression | Rejects objects in front of the target | Adjustable | Used for conveyor and shiny backgrounds. |
| Fiber optic | Fiber heads on a remote amplifier | Short | For tight spaces, high temperature, or small parts. |
| Slot / fork (photo-interrupter) | Emitter and receiver in a U-shaped body | A few mm to tens of mm | Common for flag-type limit and home sensing. |

**Excess gain** is the ratio of received light to the amount needed to trigger the output. Typical guidance is at least 1.5 in clean air and 5 to 10 or more in dusty environments. Choose the sensing mode and distance so there is adequate margin.

**Light-on versus dark-on** switching selects whether the output is active when the beam is received or when it is interrupted. For limit and safety-adjacent functions, choose the mode so that loss of light, lens contamination, or loss of power drives the system toward a trip.

#### Ultrasonic Sensors

An ultrasonic transducer emits a pulse (commonly 40 kHz to about 400 kHz) and measures the time of flight $t$ of the echo:

$$d = \frac{c \cdot t}{2}$$

The speed of sound depends strongly on temperature:

$$c \approx 331.3 + 0.606\,T \quad [\text{m/s}], \quad T \text{ in } ^\circ\text{C}$$

**Example:** At $T = 30\,^\circ\text{C}$, $c \approx 349.5$ m/s. An echo time of 5.8 ms gives $d = 349.5 \times 0.0058 / 2 \approx 1.014$ m. Using the 20 °C value of 343 m/s instead gives about 0.995 m, an error of roughly 19 mm. Many commercial sensors include built-in temperature compensation, but not all do.

**Characteristics**

- It detects most solid and liquid surfaces regardless of color or transparency, which suits clear films, glass, and liquid levels.
- It has a **blind zone** (dead band) close to the face, where the transducer is still ringing down after emitting.
- The beam angle is typically 5° to 15° or more and affects spurious detection of neighboring objects.
- Soft, porous, or angled surfaces can scatter or absorb sound, so a target must be roughly perpendicular to the beam axis.
- Air turbulence, strong air currents, and acoustic noise (compressed air blow-offs) can disturb it.
- Mutual interference between adjacent sensors needs synchronization or multiplexing.

#### Magnetic Sensors

| Type | Principle | Typical use |
| --- | --- | --- |
| Reed switch | Magnetic reeds close in an applied field | Pneumatic cylinder piston position |
| Hall-effect | Hall voltage proportional to flux density | Compact position sensors, digital Hall switches |
| Magnetoresistive (AMR, GMR, TMR) | Resistance varies with field direction or strength | High-sensitivity position and encoder tracks |
| Magnetically coded or actuated safety sensors | A coded magnet actuates a safety-rated reed or electronic sensor | Door and guard interlocking |

Magnetic sensors work through non-ferromagnetic walls (aluminum, stainless, plastic), which is why they are widespread on pneumatic cylinders and gripper jaws. External magnetic fields (welding currents, nearby motors, large steel masses) can disturb them.

#### Optical Time-of-Flight and Radar Proximity

- **Optical ToF (infrared)** modules measure distance by phase shift or pulse timing. They are compact and give a direct distance output (typically a few centimeters to a few meters), which is useful for obstacle detection on mobile robots and for gripper approach sensing.
- **Millimeter-wave radar** (for example 60 or 77 to 81 GHz) detects motion and range, and is robust against dust, fog, and light conditions. It is used in industrial presence sensing and in safety-rated variants for hazard-zone monitoring.

#### Technology Comparison

Ranges are typical and vary by manufacturer and model.

| Technology | Typical range | Targets | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Inductive | 1 to 40 mm | Metals | Rugged, immune to dirt and oil, high switching rate | Metals only, short range |
| Capacitive | 2 to 30 mm | Nearly all materials | Detects non-metals and levels through walls | Sensitive to humidity and buildup |
| Photoelectric | mm to tens of meters | Opaque objects (most modes) | Long range, fast, precise | Affected by dust, color, reflectivity |
| Ultrasonic | 2 cm to several meters | Solids, liquids, transparent objects | Color and transparency independent | Blind zone, temperature dependence, slower |
| Magnetic | 5 to 20 mm (to a coded magnet) | Magnets | Works through non-magnetic walls | Needs a magnet, sensitive to stray fields |
| Optical ToF | cm to a few meters | Most surfaces | Direct distance output, compact | Ambient light and surface sensitivity |
| Radar | decimeters to tens of meters | Moving and static objects | Robust against environment | Cost, field-of-view tuning |

### Electrical Interfaces and Signal Conventions

#### DC Output Types

- **PNP (sourcing):** the output switches the load to +24 V. It is common in Europe and in most modern PLC input modules.
- **NPN (sinking):** the output switches the load to 0 V. It is more common in some Asian markets.
- **Push-pull:** it actively drives the output both high and low, and is compatible with both input types.
- **NO versus NC (normally open / normally closed):** the output is active with the target present (NO) or active with the target absent (NC).
- **Complementary (antivalent) outputs:** a sensor with one NO and one NC output, used for dual-channel diagnostics.

**Standard 3-wire color code (IEC 60947-5-2):** brown = +24 V, blue = 0 V, black = output. A fourth wire (white) typically carries the complementary output or a teach or diagnostic function. In M12 4-pin connectors, pin 1 = L+, pin 3 = L−, pin 4 = output, and pin 2 = auxiliary.

#### NAMUR Sensors

NAMUR sensors are 2-wire sensors that change their current draw: typically at or above about 2.2 mA when undamped (target absent) and at or below about 1.0 mA when damped (target present), supplied from a nominal 8.2 V source through about 1 kΩ. The signal is evaluated by a separate amplifier. Currents well outside this window (typically below about 0.1 mA for a wire break and above about 6 mA for a short circuit) allow line fault monitoring. This makes NAMUR common in hazardous areas and process plants.

#### IO-Link

IO-Link (IEC 61131-9) is a point-to-point digital communication standard for sensors and actuators. It uses a standard 3-wire (plus shield) unshielded cable, typically up to 20 m, with M12 A-coded connectors, and runs at 4.8 kbaud (COM1), 38.4 kbaud (COM2), or 230.4 kbaud (COM3). The C/Q line carries either serial communication or standard I/O (SIO) mode.

- It transmits process data, such as the switching state and sometimes a measured value, plus diagnostics and parameters (switching points, teach, sensitivity).
- It provides identification data and allows device replacement with automatic parameter download.
- It is not itself a safety protocol, although IO-Link Safety extends the concept using a black-channel approach.

#### Analog Outputs

Distance-output proximity sensors (analog inductive, ultrasonic, optical ToF) commonly give 4 to 20 mA or 0 to 10 V. 4 to 20 mA offers wire-break detection because a healthy signal never goes to 0 mA.

#### Input Conditioning

- **Debouncing:** mechanical contacts bounce for 1 to 10 ms. Electronic sensors do not bounce but can chatter near the switching threshold. Hysteresis in the sensor and software or hardware debounce on the input prevent false edges.
- **Cable and EMC:** use shielded cable near drives, route sensor wiring apart from motor power cables, and ground shields according to the manufacturer's guidance.
- **Protection features:** most industrial sensors include reverse-polarity, short-circuit, and overload protection. Verify the load current rating and the voltage drop (typically 1 to 2.5 V at the output).
- **Leakage current:** 2-wire AC/DC sensors leak a small current in the off state. Low-impedance or LED-type inputs can falsely appear "on".

### Specifying Sensing Distance

IEC 60947-5-2 defines several sensing distance quantities for proximity switches:

| Symbol | Name | Definition |
| --- | --- | --- |
| $S_n$ | Nominal sensing distance | The nominal value of the standard target |
| $S_r$ | Real sensing distance | Measured at rated voltage and 23 °C; $0.9 S_n \le S_r \le 1.1 S_n$ |
| $S_u$ | Usable sensing distance | Over the full voltage and temperature range; $0.9 S_r \le S_u \le 1.1 S_r$ |
| $S_a$ | Assured sensing distance | The distance in which operation is guaranteed; $0 \le S_a \le 0.81 S_n$ |

Design mounting positions around $S_a$, not $S_n$. The sensor also has:

- **Hysteresis:** the difference between the switch-on and switch-off distances, typically specified as at most about 20% of $S_r$.
- **Repeatability:** the variation of $S_r$ over repeated measurements, typically at most about 10% of $S_u$ under defined conditions.

**Mounting considerations**

- The target should be at least the diameter of the sensor face (inductive) or the standard target size, and its thickness at least about 1 mm for steel.
- Keep minimum spacing between adjacent sensors (follow datasheet values) to avoid mutual interference.
- For flush mounting in metal, only use shielded sensors.
- Specify ingress protection (IP67 is typical, IP69K for washdown), temperature range, weld-field immunity, and chemical resistance as the environment demands.

### Limit Sensing

#### Purpose

Limit sensors define the extremes and references of a motion axis:

- **Overtravel limits** (end-of-travel) prevent an axis from driving past its usable range into a mechanical hard stop.
- **Home (reference) sensors** provide an absolute reference for incremental-encoder axes, so that the controller can establish a zero.
- **Index (Z) pulses** from an encoder add fine resolution to the coarse home switch position.

Absolute encoders remove the need for homing on many modern axes, but overtravel limits remain good practice.

#### Mechanical Limit Switches

A mechanical limit switch has an actuator (roller lever, plunger, rod, whisker) that mechanically operates contacts.

- **Snap-action** contacts switch rapidly regardless of actuator speed. They have a repeatable trip point and are suitable for higher-speed approach.
- **Slow-action** (creep) contacts follow the actuator speed and are more prone to arcing and unstable switching at low speed.
- **Positive opening (direct opening action) contacts** are designed so the normally closed contact is forced open by the actuator even if the contacts have welded. The requirements are in IEC 60947-5-1 Annex K. This feature is important for safety use, and these devices are marked with the ⊖ symbol.
- Contacts are typically rated for resistive and inductive loads at specific voltages and currents. At low currents (for example 24 V, 10 mA signal levels), use gold-plated or low-energy contacts, because standard power contacts can develop oxide films.

**Limitations:** limited mechanical life (millions of cycles), a small trip-point drift over time, wear on rollers, and exposure to contamination.

#### Non-Contact Limit Sensors

Inductive, Hall, magnetic, and optical slot sensors have no mechanical wear, so they are often preferred on high-duty-cycle axes. Considerations include:

- The sensor does not "bounce", but its trip point changes with target material, gap, and temperature.
- Their repeatability is typically much better than that of mechanical switches.
- Power loss, cable break, or electronics failure may produce the same signal as "no target", so the output configuration must default to a safe state.

#### Fail-Safe Wiring Principle

Wire limit signals so that a fault produces the same signal as a trip:

- Use **normally closed (NC)** limit contacts or NC-configured sensor outputs, which are active (closed or high) when the axis is in the allowed region. A wire break, lost supply, or a failed sensor then opens the circuit and triggers the limit response.
- Connect overtravel limits in series so that any one tripping interrupts the signal.

This principle is a design convention for non-safety limits. It does not by itself create a certified safety function.

#### Layered Axis Protection

A well-designed axis uses multiple independent layers, from soft to hard.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, Helvetica, sans-serif">
<rect width="760" height="270" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Linear Axis Protection Layers (svg_diagram)</text>
<rect x="40" y="100" width="60" height="40" fill="#f4b6b6" />
<rect x="100" y="100" width="60" height="40" fill="#f8d0a0" />
<rect x="160" y="100" width="60" height="40" fill="#f6eca0" />
<rect x="220" y="100" width="320" height="40" fill="#c9e8c9" />
<rect x="540" y="100" width="60" height="40" fill="#f6eca0" />
<rect x="600" y="100" width="60" height="40" fill="#f8d0a0" />
<rect x="660" y="100" width="60" height="40" fill="#f4b6b6" />
<g stroke="#333333" stroke-width="2">
<line x1="40" y1="90" x2="40" y2="150" />
<line x1="100" y1="90" x2="100" y2="150" />
<line x1="160" y1="90" x2="160" y2="150" />
<line x1="220" y1="90" x2="220" y2="150" />
<line x1="380" y1="90" x2="380" y2="150" stroke-dasharray="4 3" />
<line x1="540" y1="90" x2="540" y2="150" />
<line x1="600" y1="90" x2="600" y2="150" />
<line x1="660" y1="90" x2="660" y2="150" />
<line x1="720" y1="90" x2="720" y2="150" />
</g>
<rect x="340" y="106" width="80" height="28" fill="#9fb4c7" stroke="#333333" />
<text x="380" y="125" text-anchor="middle" font-size="12" fill="#111111">Carriage</text>
<g font-size="11" fill="#222222" text-anchor="middle">
<text x="40" y="82">Hard stop</text>
<text x="160" y="82">Hard limit</text>
<text x="380" y="82">Home switch</text>
<text x="600" y="82">Hard limit</text>
<text x="720" y="82">Hard stop</text>
<text x="100" y="170">Safety limit</text>
<text x="220" y="170">Soft limit</text>
<text x="540" y="170">Soft limit</text>
<text x="660" y="170">Safety limit</text>
</g>
<g font-size="11" fill="#222222">
<text x="40" y="205">Soft limit: controller software decelerates and rejects moves beyond the boundary.</text>
<text x="40" y="222">Hard limit: sensor input to the drive or controller stops motion and raises a fault.</text>
<text x="40" y="239">Safety limit: safety-rated sensor and logic trigger a safe stop (for example Safe Torque Off).</text>
<text x="40" y="256">Hard stop: mechanical bumper or stop absorbs any residual energy.</text>
</g>
</svg>

**Placement rule:** the distance from each limit to the next layer must exceed the axis stopping distance at maximum speed plus latency:

$$d_{stop} = \frac{v^2}{2a} + v \cdot t_{latency}$$

**Example:** An axis at $v = 0.5$ m/s with a deceleration of $a = 5$ m/s² and a total sensor-to-drive latency of 20 ms has $d_{stop} = 0.25/10 + 0.5 \times 0.02 = 0.025 + 0.010 = 0.035$ m, or 35 mm. The spacing between the hard limit and the hard stop must be comfortably larger than 35 mm, including tolerance.

**Maximum target speed for a pulse-type sensor:** a sensor with maximum switching frequency $f_{max}$ detecting alternating targets and gaps of combined pitch $p$ can follow a target velocity of at most

$$v_{max} = f_{max} \cdot p$$

For 10 mm targets separated by 10 mm gaps ($p = 20$ mm) and $f_{max} = 1$ kHz, $v_{max} = 20$ m/s. At 2 m/s the signal frequency is only 100 Hz, well within range.

#### Homing Sequence

A robust homing sequence for an incremental axis combines a home switch with the encoder index pulse:

1. Move toward the home switch at a moderate speed.
2. On detecting the switch, stop and reverse out of it by a small distance.
3. Approach the switch again at a slow speed, so the trip point is repeatable and not affected by deceleration lag.
4. Continue to the first encoder index pulse beyond the switch edge.
5. Set the position counter to the configured offset and enable soft limits.

```python
# Illustrative homing state machine (hypothetical axis API; adapt to a real drive or controller)
from enum import Enum, auto

class Homing(Enum):
    IDLE = auto(); SEEK_FAST = auto(); BACKOFF = auto()
    SEEK_SLOW = auto(); SEEK_INDEX = auto(); DONE = auto(); FAULT = auto()

def homing_step(state, axis, cfg):
    if state == Homing.SEEK_FAST:
        axis.move_velocity(-cfg.fast_speed)
        if axis.home_switch():                  # debounced digital input
            axis.stop()
            return Homing.BACKOFF
        if axis.hard_limit_tripped():           # reached the wrong end of travel
            axis.stop()
            return Homing.FAULT
    elif state == Homing.BACKOFF:
        if axis.move_relative_done(cfg.backoff_mm):
            return Homing.SEEK_SLOW
    elif state == Homing.SEEK_SLOW:
        axis.move_velocity(-cfg.slow_speed)
        if axis.home_switch():
            return Homing.SEEK_INDEX
    elif state == Homing.SEEK_INDEX:
        if axis.index_pulse_latched():
            axis.set_position(cfg.home_offset)
            axis.stop()
            return Homing.DONE
    return state
```

### Safety Sensors

#### Standards Landscape

Safety sensors are selected and applied within a risk-reduction framework. The main standards are:

| Standard | Subject |
| --- | --- |
| ISO 12100 | General principles for risk assessment and risk reduction |
| ISO 13849-1 / -2 | Safety-related parts of control systems: Performance Level (PL), categories, validation |
| IEC 62061 | Functional safety of machinery electrical control systems (Safety Integrity Level, SIL) |
| IEC 61508 | Functional safety of electrical, electronic, and programmable electronic systems (basis for SIL) |
| IEC 61496 | Electro-sensitive protective equipment (ESPE): light curtains, scanners, vision-based devices (Type 2, 3, 4) |
| IEC 60947-5-3 | Proximity devices with defined behavior under fault conditions (PDDB) |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13850 | Emergency stop function |
| ISO 13851 | Two-hand control devices |
| ISO 13856-1 / -3 | Pressure-sensitive mats and pressure-sensitive edges and bumpers |
| IEC 60204-1 | Electrical equipment of machines, including stop categories 0, 1, 2 |
| ISO 10218-1 / -2 | Safety requirements for industrial robots and robot systems |
| ISO/TS 15066 | Collaborative robot safety (power and force limiting, speed and separation monitoring) |
| ISO 3691-4, ANSI/RIA R15.08 | Driverless industrial trucks and industrial mobile robots |

Editions change and regional adoption differs. ISO 10218 received a major revision in 2025. [Unverified] The revision appears to integrate collaborative-operation requirements that were previously in ISO/TS 15066, so confirm the current normative status and edition with the standards body before design.

#### Safety Device Types

**Light curtains and light grids (ESPE)**

A light curtain is an array of paired emitters and receivers that creates a protective field. Interruption of any beam triggers the safety output.

- **Resolution (detection capability)** is the smallest object guaranteed to be detected. Typical classes are 14 mm (finger), 30 mm (hand), and 40 mm or more (arm and body); multi-beam grids with 2 to 4 beams protect against body access.
- **Type** 2, 3, or 4 (IEC 61496-1) reflects the fault tolerance. Type 4 is the highest and typically supports up to PL e / SIL 3.
- **Response time** (typically in the range of 5 to 30 ms) enters the minimum safety distance calculation.
- **Muting** temporarily bypasses a curtain so material can pass, using separate muting sensors in specific arrangements, while protecting people. **Blanking** disables protection for defined beams, and must be configured so detection capability is not compromised.

**Safety laser scanners**

A scanning laser rangefinder (typically a rotating mirror) monitors a two-dimensional area (up to about 270° or more).

- It has a configurable **protective field** (triggers a safety stop) and one or more **warning fields** (trigger slow-down or a warning).
- Many scanners hold multiple field sets that a PLC switches according to machine state, speed, or direction.
- They suit horizontal area monitoring (floor-level approach to robot cells) and mobile-robot obstacle protection.
- Detection capability depends on the field range and configured resolution (for example 30 to 70 mm). Check manufacturer data.

**Interlock switches (guard-door monitoring)**

An interlock switch detects whether a guard is closed and, if so configured, locks it.

- **Tongue (actuator) switches** have a mechanically coded actuator that enters the switch head.
- **Magnetic coded sensors** and **RFID-coded sensors** are non-contact, with a coded actuator.
- **Solenoid-locking (guard-locking) interlocks** hold the guard closed until the hazard has ceased (for example while an axis coasts down).
- **Coding level (ISO 14119):** low, medium, and high coding refer to the number of actuator variants (about 1 to 9, 10 to 1000, and more than 1000). Higher coding makes defeating the device with a spare actuator harder.
- Mount devices and actuators so that defeating is difficult (non-removable fasteners, concealed location).

**Safety mats and edges**

Pressure-sensitive mats detect a person standing on them, and pressure-sensitive edges and bumpers detect contact with a moving machine element. Both use safety-rated contact or conductive-rubber sensing and are designed so a fault results in a stop signal (ISO 13856).

**Enabling devices and emergency stops**

- A **three-position enabling device** (ISO 12100, IEC 60947-5-8) outputs a signal only in the middle position. Releasing it (position 1) or squeezing it hard (position 3, panic) removes the enable. Releasing from position 3 should not re-enable.
- An **emergency stop** (ISO 13850) is a complementary protective measure. It is not a substitute for guarding or presence sensing, and it must always be available and unambiguous.
- **Two-hand controls** (ISO 13851, types I to III) require both hands to be at defined positions simultaneously.

**Safety proximity sensors (PDDB)**

Safety-rated inductive or magnetic proximity devices, sometimes called PDDB under IEC 60947-5-3, have a defined behavior under fault conditions and can be used for non-contact guard monitoring. They typically have dual-channel outputs and internal diagnostics.

**Radar and 3D safety cameras**

Safety radar and 3D time-of-flight or stereo safety cameras monitor three-dimensional zones, detect approach in layered volumes, and handle environments (dust, light variation) where optical scanners may be limited. Vision-based protective devices are covered by IEC 61496-4.

**Collaborative-robot sensing**

For robots operating without fencing, ISO/TS 15066 defines four collaborative operating modes:

1. **Safety-rated monitored stop (SMS):** the robot stops when a person enters the collaborative space and may resume automatically when they leave.
2. **Hand guiding (HG):** an operator guides the robot through a handle or device with an enabling device.
3. **Speed and separation monitoring (SSM):** the robot's speed varies with the distance to detected persons.
4. **Power and force limiting (PFL):** contact is allowed, but forces and pressures are limited to values below injury thresholds.

SSM relies on safety-rated area sensors (scanners, radar, 3D cameras). PFL relies on force and torque sensing, joint torque sensing, skins, or intrinsically limited power, combined with body-region pain and injury limits in the standard.

#### Minimum Safety Distance (ISO 13855)

A person must not be able to reach the hazard before it has stopped. The minimum distance between the sensing field and the hazard is:

$$S = (K \cdot T) + C$$

where:

- $S$ = minimum distance from the hazard to the sensing field (mm)
- $K$ = approach speed of the body or body part (mm/s); the standard gives 2000 mm/s for the general case, with 1600 mm/s permitted for distances above 500 mm (consult the current edition)
- $T = t_1 + t_2$ = total stopping time (s), comprising the sensor and control-system response time $t_1$ and the machine stopping time $t_2$
- $C$ = additional intrusion distance (mm). For a detection capability $d \le 40$ mm, $C = 8(d - 14)$ (not less than 0). For larger $d$, the standard gives larger fixed values (such as 850 mm for arm-reach cases)

**Example:** Light curtain with $d = 30$ mm, $t_1 = 20$ ms, machine stopping time $t_2 = 150$ ms, vertical field with perpendicular approach:

$$T = 0.020 + 0.150 = 0.170\ \text{s}$$



$$C = 8(30 - 14) = 128\ \text{mm}$$



$$S = 2000 \times 0.170 + 128 = 468\ \text{mm}$$

Because $S \le 500$ mm, $K = 2000$ mm/s is appropriate and the sensing field must be at least 468 mm from the hazard. Always verify with the formulas, tables, and direction-of-approach cases in the current edition of the standard, and use the measured (not nominal) stopping time with a safety margin.

#### Speed and Separation Monitoring Distance

For a collaborative SSM application, the protective separation distance is:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the person moves during the system's reaction and stopping time, $S_r$ the distance the robot moves during the reaction time, $S_s$ the robot stopping distance, $C$ the intrusion distance, $Z_d$ the person position uncertainty from the sensor, and $Z_r$ the robot position uncertainty. The distance is evaluated continuously, and robot speed is reduced or the robot stopped as $S_p$ approaches the measured separation.

### Functional Safety Metrics

#### Performance Level and SIL

| Level | ISO 13849-1 PL | Average probability of dangerous failure per hour (PFH$_D$) | IEC 62061 / 61508 SIL |
| --- | --- | --- | --- |
| Lowest | a | $\ge 10^{-5}$ to $< 10^{-4}$ | none |
|  | b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ | none |
|  | c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 (overlaps) |
|  | d | $\ge 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| Highest | e | $\ge 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The required PL (PL$_r$) is determined by a risk graph based on severity, frequency and duration of exposure, and possibility of avoidance. The achieved PL depends on the following parameters.

- **Category (B, 1, 2, 3, 4):** the structural architecture. Category 3 (single-fault tolerance, with diagnostics) is typical for dual-channel interlocks and PL d. Category 4 (fault tolerance with accumulated faults and high diagnostics) is typical for PL e.
- **MTTF$_d$** (mean time to dangerous failure per channel): low (3 to less than 10 years), medium (10 to less than 30 years), or high (30 to 100 years). Values are capped at 100 years per channel.
- **Diagnostic coverage (DC):** none (less than 60%), low (60% to less than 90%), medium (90% to less than 99%), or high (99% or more).
- **Common cause failure (CCF) measures:** a score of at least 65 points from the standard's checklist (separation, diversity, protection against overvoltage, environmental conditions) is required for Categories 2, 3, and 4.

#### MTTF$_d$ for Electromechanical Components

For components that wear by operating cycles (interlock contacts, relays), use the manufacturer's $B_{10d}$ (the number of cycles at which 10% of the sample fail dangerously):

$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}, \qquad n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600}{t_{cycle}}$$

where $d_{op}$ is operating days per year, $h_{op}$ operating hours per day, and $t_{cycle}$ the mean time between cycles (seconds).

**Example:** A positive-opening interlock switch with $B_{10d} = 2{,}000{,}000$ cycles, operated 220 days per year, 16 hours per day, one cycle every 120 s:

$$n_{op} = \frac{220 \times 16 \times 3600}{120} = 105{,}600\ \text{cycles/year}$$



$$MTTF_d = \frac{2{,}000{,}000}{0.1 \times 105{,}600} \approx 189\ \text{years}$$

This is capped at 100 years ("high"). Note that the achievable PL still depends on the architecture, DC, and CCF, not just on the MTTF$_d$.

#### Fault Exclusion and Series Connection

- **Fault exclusion** (ISO 13849-2) allows certain faults (such as mechanical breakage of well-tried components under defined conditions) to be excluded from analysis, with justification.
- **Series connection of interlocks or OSSD devices:** daisy-chaining many contacts or safe sensors into one dual-channel loop can mask faults. A switch that fails to a dangerous state may be hidden because another switch is open. This limits the achievable DC and PL, so follow the manufacturer's guidance, ISO 14119, and ISO/TR 24119 (evaluation of fault masking in series connections).

### Safety Integration Architecture

#### Safety Function Chain

A safety function has three subsystems: **input** (sensor), **logic** (evaluation), and **output** (final element). The overall PL or SIL comes from the combination of all three, not from the sensor alone.

```mermaid
flowchart LR
    S1["Safety sensor<br/>light curtain, scanner, interlock"] -->|"OSSD A and B or dual channel"| L["Safety logic<br/>safety relay or safety PLC"]
    L -->|"Safety outputs"| O["Final elements<br/>contactors or drive STO inputs"]
    O --> M["Motors and actuators<br/>de-energized or torque removed"]
    L -. "Diagnostics" .-> D["Standard PLC and HMI<br/>status and fault messages"]
    R["Reset button<br/>manual, monitored"] --> L
```

#### Safe Drive Functions

The final element is often a drive's built-in safety function, defined in IEC 61800-5-2:

- **STO (Safe Torque Off):** removes the energy that can cause rotation or force. It corresponds to an uncontrolled stop (stop category 0).
- **SS1 (Safe Stop 1):** the drive decelerates in a monitored ramp and then triggers STO (stop category 1).
- **SS2 (Safe Stop 2):** the drive decelerates and then holds position with monitoring (stop category 2).
- **SLS (Safely Limited Speed):** the drive monitors speed against a limit.
- **SOS, SDI, SLP:** Safe Operating Stop, Safe Direction, Safely Limited Position.

Safety-rated limit sensors or encoders can feed these functions so that the drive itself enforces end-of-travel and speed limits.

#### Signal Types and Interfaces for Safety Sensors

- **OSSD (Output Signal Switching Devices):** a pair of redundant, usually PNP, 24 V outputs from ESPE. Both go high in the "safe to run" state and both drop when the field is interrupted. They typically emit short test pulses (often below about 1 ms) to detect shorts and cross-faults. Input modules must tolerate these pulses.
- **Dual-channel contacts** from interlocks, e-stops, and enabling devices: the logic monitors both channels, checks that they change state within a **discrepancy time**, and requires both to be in the safe state before a reset is accepted. Cross-fault detection uses pulsed supply lines or separate contact power.
- **Safety fieldbus profiles:** PROFIsafe (PROFIBUS/PROFINET), CIP Safety (EtherNet/IP), FSoE (Fail Safe over EtherCAT), openSAFETY, and IO-Link Safety. They use the **black channel** principle, in which the safety layer adds sequence numbers, time-outs, CRCs, and addressing on top of a standard, untrusted transport and detects any corruption there.
- **Reset:** a manual, monitored reset (with detection of a stuck or taped button) is required in many cases so the machine cannot restart automatically after a protective stop.

#### Dual-Channel Monitoring Logic (Educational)

The following IEC 61131-3 Structured Text block illustrates discrepancy monitoring. It is educational code and **not** a certified safety function. A real safety function must run on a safety-rated controller using its certified function blocks.

```iecst
FUNCTION_BLOCK FB_DualChannelMonitor
VAR_INPUT
    ch_a             : BOOL;               // TRUE = guard closed (NC contact)
    ch_b             : BOOL;               // TRUE = guard closed (normalized polarity)
    reset            : BOOL;               // manual reset command
    discrepancy_time : TIME := T#500MS;
END_VAR
VAR_OUTPUT
    enable : BOOL;                         // TRUE = safe to run
    fault  : BOOL;
END_VAR
VAR
    t_disc   : TON;
    r_reset  : R_TRIG;
    mismatch : BOOL;
END_VAR

mismatch := ch_a <> ch_b;
t_disc(IN := mismatch, PT := discrepancy_time);
IF t_disc.Q THEN
    fault := TRUE;                         // latch discrepancy fault
END_IF;

r_reset(CLK := reset);
// Re-arm only after both channels have returned to the open (safe) state
IF fault AND r_reset.Q AND NOT ch_a AND NOT ch_b THEN
    fault := FALSE;
END_IF;

enable := ch_a AND ch_b AND NOT fault;
```

#### Mobile Robots and Layered Protective Fields

Autonomous mobile robots typically use safety laser scanners with several switchable field sets. Protective fields are sized with the vehicle stopping distance at each speed, which is the same $S = K \cdot T + C$ logic applied to a moving machine. Fields shrink at low speed (docking, narrow aisles) and grow at high speed. Bumpers and a hardware emergency stop remain as last-resort layers.

### Software Integration

#### URDF Joint and Safety Controller Limits (ROS)

In ROS, joint limits and soft limits are described in the robot model (URDF):

```xml
<joint name="slide_joint" type="prismatic">
  <parent link="base_link"/>
  <child link="carriage_link"/>
  <axis xyz="1 0 0"/>
  <limit lower="0.0" upper="0.80" effort="200" velocity="0.5"/>
  <safety_controller soft_lower_limit="0.02" soft_upper_limit="0.78"
                     k_position="100" k_velocity="50"/>
</joint>
```

The `limit` tag gives the hard kinematic limits and the `safety_controller` tag describes software soft limits. These are software constructs used by motion planning and controllers. They do not replace hardware limit sensors or a safety function.

#### Publishing Range Data in ROS 2

Distance-output proximity sensors map naturally to the `sensor_msgs/msg/Range` message:

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Range

class UltrasonicNode(Node):
    def __init__(self):
        super().__init__('ultrasonic_node')
        self.pub = self.create_publisher(Range, 'sonar/range', 10)
        self.timer = self.create_timer(0.05, self.tick)   # 20 Hz
        self.window = []

    def read_echo_seconds(self) -> float:
        raise NotImplementedError   # replace with the driver call

    def tick(self):
        temp_c = 25.0                                      # replace with a measured temperature
        c = 331.3 + 0.606 * temp_c
        t = self.read_echo_seconds()
        d = c * t / 2.0

        self.window = (self.window + [d])[-5:]             # 5-sample median filter
        d_f = sorted(self.window)[len(self.window) // 2]

        msg = Range()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.header.frame_id = 'sonar_link'
        msg.radiation_type = Range.ULTRASOUND
        msg.field_of_view = 0.26                           # rad, check the datasheet
        msg.min_range = 0.05
        msg.max_range = 4.0
        msg.range = float(d_f)
        self.pub.publish(msg)

def main():
    rclpy.init()
    rclpy.spin(UltrasonicNode())
```

Treat out-of-range or invalid readings explicitly (for example `inf` or `nan`, following the message convention) rather than passing stale values downstream.

### Selecting a Sensor

```mermaid
flowchart TD
    A["Define the detection task"] --> B{"Personnel protection needed?"}
    B -->|Yes| C["Risk assessment per ISO 12100 and required PL or SIL"]
    C --> D["Select certified safety device: curtain, scanner, interlock, mat, radar"]
    D --> D2["Verify safety distance, response time and category"]
    B -->|No| E{"Target material?"}
    E -->|Metal only| F["Inductive"]
    E -->|Non-metal or liquid, short range| G["Capacitive"]
    E -->|Any, longer range| H{"Surface and ambient conditions?"}
    H -->|Clean, opaque, defined reflectivity| I["Photoelectric"]
    H -->|Transparent, dusty, color varies| J["Ultrasonic or ToF"]
    H -->|Behind non-magnetic wall| K["Magnetic with actuating magnet"]
    F --> L["Check range, mounting, IP rating and output type"]
    G --> L
    I --> L
    J --> L
    K --> L
```

**Selection checklist**

1. What is the target (material, size, speed, surface)?
2. What operating distance with margin ($S_a$) is needed?
3. What are the environmental conditions (temperature, contamination, washdown, EMC, weld fields, hazardous area)?
4. What response time and switching frequency does the process need?
5. What electrical output and interface (PNP/NPN, NO/NC, IO-Link, analog, NAMUR, OSSD) does the controller support?
6. Is a failure safety-relevant? If so, use a certified safety device and a documented safety function.
7. What happens on loss of power, cable break, or sensor failure, and is the resulting state safe?

### Failure Modes and Diagnostics

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Missed detection | Gap too large, wrong target material, contamination, drift | Use $S_a$ margin, material factor, cleaning, periodic checks |
| False trigger | EMI, reflective background, mutual interference, vibration | Shielding, background suppression, spacing, sensor synchronization |
| Output stuck on or off | Electronic failure, welded contacts | Dual-channel with discrepancy checks, positive-opening contacts |
| Wire break or short | Cable fatigue on moving axes | NC fail-safe wiring, line monitoring (NAMUR, 4 to 20 mA), drag-chain-rated cable |
| Mechanical misalignment | Bracket loosened, shifted mount | Positive mounting, locking compound, alignment marks |
| Switching point drift | Temperature, wear | Re-teach, periodic verification, use a sensor with temperature compensation |
| Tampering or bypass | Spare actuator, taped button, jumper | High coding level, concealed mounting, tamper monitoring |

**Diagnostics practice**

- Monitor transitions: a limit sensor that has not changed state for a long period on an axis expected to move may be stuck.
- Use dual-channel plausibility checks (for example, NO and NC from one sensor must always be opposite).
- Use the IO-Link diagnostic data (signal quality, temperature, contamination warnings) where available.
- Use test pulses and forced test cycles on safety sensors at the intervals the manufacturer and standards require.
- Account for the standard mission time (20 years by default in ISO 13849-1) and plan replacement or proof testing accordingly.

### Commissioning and Verification

1. **Mechanical checks:** gap, alignment, target size, and fastening torque, with the axis moved manually through its range.
2. **Electrical checks:** polarity, supply voltage, output type (PNP/NPN), logic sense (NO/NC), and shielding.
3. **Functional tests of limits:** trip each limit at low speed and confirm the correct response (soft limit decelerates, hard limit faults, safety limit removes torque). Confirm that disconnecting each sensor produces a trip.
4. **Stopping-distance measurement:** measure the actual stopping distance and time at maximum speed from each layer and compare against the design values.
5. **Safety device verification:** use the test piece specified by the manufacturer for light curtains and scanners, verify field geometry and every configured field set, and measure the machine stopping time $t_2$ to validate the safety distance.
6. **Interlock checks:** open and close each guard, confirm the stop, confirm that reset behavior is correct, and verify solenoid-lock release timing.
7. **Documentation:** record the sensor parameters, safety distance calculations, PL/SIL calculations, test results, and the periodic test schedule.

Safety validation requires qualified personnel and must follow the applicable standards for the machine and region. Behavior and requirements may vary by device, manufacturer, standard edition, and jurisdiction.

### Common Pitfalls

- Designing to the nominal $S_n$ instead of the assured $S_a$, which causes intermittent detection with temperature or voltage variation.
- Forgetting the correction factor for non-steel targets on inductive sensors.
- Using a standard (non-safety) sensor to protect people.
- Wiring limit sensors normally open, so a broken wire silently disables protection.
- Placing the limit sensor so close to the hard stop that the axis cannot stop in time at full speed.
- Ignoring the machine stopping time, or using the nominal instead of the measured value, in the safety distance calculation.
- Daisy-chaining many interlock switches in one loop without considering fault masking.
- Not temperature-compensating ultrasonic readings in environments with large temperature swings.
- Leaving blanking or muting configured more permissively than the risk assessment allows.
- Treating a software soft limit as protection when the hardware or safety layer is absent.

**Key Points**

- Proximity, limit, and safety sensors share technologies (inductive, capacitive, photoelectric, ultrasonic, magnetic, radar) but are engineered to very different standards of integrity.
- Select proximity sensors for the target and environment, and design around the assured sensing distance $S_a$ rather than the nominal value.
- Limit protection should be layered: soft limit, hard limit, safety limit, mechanical stop. Spacing must exceed the stopping distance $d_{stop} = v^2/(2a) + v \cdot t_{latency}$.
- Wire limit and guard signals fail-safe (normally closed, wire break equals trip) and use positive-opening contacts or dual-channel redundancy where relevant.
- Safety sensing is a function (sensor, logic, final element) validated against a required PL or SIL, using certified devices, diagnostics, and a documented risk assessment.
- The minimum safety distance $S = K \cdot T + C$ must use measured response and stopping times.
- Collaborative operation (SMS, HG, SSM, PFL) depends on safety-rated area sensing and force or torque limiting, and SSM relies on a continuously computed protective separation distance.

**Conclusion**

Proximity, limit, and safety sensors form the foundational perception layer of an automated system. Their value comes from correct application: choosing the physical principle that matches the target and environment, specifying sensing distance with margin, wiring and configuring signals so faults produce a safe state, and layering protections so no single failure leads to a crash or injury. Where people are at risk, the sensor becomes one element of a validated safety function, and the standards, calculations, certified hardware, and verification evidence are as important as the sensor itself.

**Related Topics**

- Safe Torque Off and drive-integrated safety functions (SS1, SS2, SLS, SLP)
- Risk assessment methodology and risk graphs (ISO 12100, ISO 13849-1)
- Safety fieldbus profiles (PROFIsafe, CIP Safety, FSoE, IO-Link Safety)
- Encoders and absolute position feedback, including safety-rated encoders
- Force/torque sensing and collision detection for collaborative robots
- Speed and separation monitoring with 3D sensing and safety radar
- Muting and blanking design for material-flow openings
- Mobile robot safety (protective field switching, ISO 3691-4)
- Predictive maintenance using IO-Link sensor diagnostics
- Hazardous-area sensing (NAMUR, intrinsic safety, ATEX)