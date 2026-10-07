## Sensing Technologies: Inductive, Capacitive, Ultrasonic, and Optical


### Overview

Proximity and presence sensors detect objects without physical contact. In a Programmable Logic Controller (PLC) system, a sensor converts a physical condition (presence of metal, a liquid level, a distance, a light beam interruption) into an electrical signal that a PLC input module reads as either a discrete (ON/OFF) or analog (continuous) value. Four sensing principles dominate industrial automation: inductive, capacitive, ultrasonic, and optical (photoelectric).

**Key Points**

- Non-contact sensing eliminates mechanical wear, which is a limitation of limit switches.
- The sensing principle determines which target materials can be detected.
- Rated (nominal) sensing range is specified for a standard target; the real range varies with material, size, temperature, and mounting.
- Output type (PNP/NPN, NO/NC, analog) must match the PLC input module.

### Comparison Summary

| Property | Inductive | Capacitive | Ultrasonic | Optical (Photoelectric) |
| --- | --- | --- | --- | --- |
| Physical principle | Eddy-current damping of an oscillator | Change in capacitance (dielectric) | Time-of-flight of sound pulses | Light emission and reception |
| Detects | Metals (ferrous and non-ferrous) | Nearly any material (metals, plastics, liquids, powders, wood) | Solid, liquid, granular, powder surfaces | Anything that blocks or reflects light |
| Typical range | 1 mm to about 40 mm | 2 mm to about 40 mm (adjustable) | 20 mm to about 10 m | mm to tens of meters |
| Output | Discrete (analog variants exist) | Discrete | Discrete or analog (0-10 V, 4-20 mA) | Discrete (analog variants exist) |
| Sensitive to | Target metal type, size | Humidity, buildup, target dielectric constant | Temperature, soft or angled surfaces, air turbulence | Dust, ambient light, target color and gloss |
| Relative cost | Low | Low to medium | Medium to high | Low to high |

### Inductive Sensors

#### Operating Principle

An inductive sensor contains four main blocks: an oscillator with a coil, a demodulator (detector), a trigger (Schmitt trigger), and an output stage. The coil generates a high-frequency alternating electromagnetic field (typically in the kHz to hundreds of kHz range) at the sensing face. When a metallic target enters the field, eddy currents are induced in the target. These currents draw energy from the oscillator, reducing its amplitude. The detector measures the amplitude drop and the trigger switches the output when the amplitude crosses a threshold.

```mermaid
flowchart LR
    A[Oscillator + Coil] --> B[Target enters field]
    B --> C[Eddy currents induced in target]
    C --> D[Oscillator amplitude drops]
    D --> E[Demodulator / Detector]
    E --> F[Schmitt Trigger]
    F --> G[Output Stage: PNP / NPN]
    G --> H[PLC Input]
```

#### Key Specifications

- **Nominal sensing distance ($S_n$):** The rated switching distance for a standard target (typically a square mild-steel plate, 1 mm thick, with side length equal to the sensing face diameter or $3 S_n$, whichever is larger).
- **Assured operating distance ($S_a$):** The range in which reliable operation is guaranteed across temperature and voltage variations, commonly $S_a = 0.81 \cdot S_n$.
- **Hysteresis:** The difference between the switch-on and switch-off distances, typically 3% to 20% of $S_n$. It prevents output chatter near the threshold.
- **Switching frequency:** Maximum ON/OFF cycles per second (roughly 100 Hz to several kHz depending on the model).
- **Flush (shielded) vs. non-flush (unshielded):** Shielded sensors have a metal band around the coil that focuses the field forward, allowing flush mounting in metal but giving a shorter range. Unshielded sensors have a longer range but need free space around the sensing face.

#### Reduction (Correction) Factors

The nominal range applies to mild steel. Other metals reduce the effective range. The values below are typical; [Inference] exact factors vary by manufacturer and model, so consult the datasheet.

| Target material | Typical correction factor |
| --- | --- |
| Mild steel (Fe 360) | 1.0 |
| Stainless steel | about 0.7 to 0.9 |
| Brass | about 0.35 to 0.50 |
| Aluminum | about 0.35 to 0.50 |
| Copper | about 0.25 to 0.45 |

The effective sensing distance is:

$$S_{eff} = S_n \cdot K_{material}$$

**Example**

A shielded inductive sensor has $S_n = 4\ \text{mm}$. Detecting an aluminum part with $K = 0.4$:

$$S_{eff} = 4 \cdot 0.4 = 1.6\ \text{mm}$$

The sensor must therefore be mounted so the aluminum target passes within about 1.6 mm, ideally less, to stay inside the assured operating range.

#### Variants

- **Factor 1 sensors:** Designed to have the same range for all metals, removing the need for correction factors.
- **Ferrous-only sensors:** Respond only to ferrous metals, useful for ignoring aluminum chips or fixtures.
- **Analog inductive sensors:** Provide an output proportional to distance (e.g., 4-20 mA), used for position and gauging.
- **Ring and slot types:** Detect small parts passing through a ring or slot.

#### Typical Applications

Machine tool position detection, conveyor part presence, gear tooth counting (speed sensing), end-of-travel detection on cylinders, and metal-can detection.

### Capacitive Sensors

#### Operating Principle

A capacitive sensor forms an open capacitor at its sensing face using two electrodes. The electrodes are part of an oscillator (RC circuit). When any material with a dielectric constant higher than air enters the electric field, the capacitance increases. This change alters the oscillator behavior and, once it crosses a threshold, the output switches.

The capacitance of a parallel-plate model is:

$$C = \frac{\varepsilon_0 \varepsilon_r A}{d}$$

where $\varepsilon_0$ is the permittivity of free space, $\varepsilon_r$ is the relative dielectric constant of the target, $A$ is the effective plate area, and $d$ is the separation distance. A higher $\varepsilon_r$ produces a larger capacitance change and a longer effective sensing range.

#### Dielectric Constants of Common Materials

Values are approximate and vary with temperature, purity, and moisture content.

| Material | Approximate $\varepsilon_r$ |
| --- | --- |
| Air | 1.0 |
| Paper, dry wood | 2 to 4 |
| PVC, plastics | 3 to 5 |
| Glass | 3.7 to 10 |
| Oil | about 2 to 2.5 |
| Ethanol | about 25 |
| Water | about 80 |

Because water has a very high dielectric constant, capacitive sensors respond strongly to water-containing materials.

#### Adjustment and Behavior

- Most capacitive sensors have a **sensitivity potentiometer** (or teach-in function) to tune the switching threshold.
- Sensing through non-metallic container walls (glass, plastic) is possible, enabling non-invasive level detection.
- Reduced sensitivity is expected with low-$\varepsilon_r$ targets such as dry powders and plastics.
- Shielded (flush) and unshielded (non-flush) versions exist, similar to inductive sensors.

**Example**

Detecting the level of a water-based liquid through a plastic tank wall: mount the sensor against the outside of the wall at the desired level height and adjust sensitivity until the output switches when liquid is present at that height but not when the tank is empty. Foam or residue clinging to the inner wall can cause false triggering, which is a known limitation.

#### Limitations

- Sensitive to humidity, condensation, and material buildup on the sensing face.
- Metal objects are detected at long range as well, so it is not selective.
- Requires calibration for each application.

#### Typical Applications

Level detection of liquids and bulk solids (grain, plastic granules, sugar), detecting material through packaging (e.g., checking fill in cardboard boxes), and detecting non-metallic parts.

### Ultrasonic Sensors

#### Operating Principle

An ultrasonic sensor emits short bursts of high-frequency sound (typically 40 kHz to 400 kHz, above human hearing) using a piezoelectric transducer. The sound reflects off a target and returns as an echo. The sensor measures the time of flight ($t$) between transmission and reception. The distance is:

$$d = \frac{v \cdot t}{2}$$

where $v$ is the speed of sound in air. The factor of 2 accounts for the round trip.

The speed of sound in air varies with temperature:

$$v \approx 331.3 + 0.606\,T\ \text{(m/s)}$$

where $T$ is the air temperature in degrees Celsius.

**Example**

At $T = 20\,^{\circ}\text{C}$, $v \approx 343.4\ \text{m/s}$. If the echo returns after $t = 5.8\ \text{ms}$:

$$d = \frac{343.4 \cdot 0.0058}{2} \approx 0.996\ \text{m}$$

The target is approximately 1 m away. Without temperature compensation, a 20 degree Celsius temperature error changes $v$ by about 12 m/s, which is roughly 3.5% error in distance. Many industrial sensors include built-in temperature compensation.

```mermaid
sequenceDiagram
    participant S as Sensor Transducer
    participant T as Target
    S->>T: Transmit ultrasonic burst
    Note over S: Start timer
    T-->>S: Echo returns
    Note over S: Stop timer, compute d = v*t/2
    S->>S: Output switch or analog signal
```

#### Key Specifications

- **Blind zone (dead band):** A minimum distance close to the sensor face where detection is not possible, because the transducer is still ringing after transmitting. Targets in this zone can produce erratic or no readings.
- **Beam angle:** The sound cone typically spans roughly 5 to 15 degrees, depending on the model, so nearby objects at the side can cause false echoes.
- **Operating modes:** Diffuse (echo) mode, and through-beam or retro-reflective mode for detecting objects that absorb sound.
- **Outputs:** Discrete (switching point or window mode) or analog (0-10 V, 4-20 mA), and some models provide IO-Link or other digital interfaces.
- **Resolution and repeatability:** Vary by model, generally in the sub-millimeter to millimeter range for short-range sensors.

#### Strengths and Limitations

**Key Points**

- Detects targets regardless of color, transparency, or material (glass, clear plastic, liquids), making it useful where optical sensors struggle.
- Unaffected by ambient light and largely by dust and fog at typical concentrations.
- Performance degrades with soft or sound-absorbing surfaces (foam, fabric), steeply angled reflective surfaces that deflect the echo away, and strong air currents or thermal gradients.
- Sensitive to extreme temperature changes, pressure, and high-frequency acoustic noise (such as compressed-air leaks).
- Multiple ultrasonic sensors close together can cross-talk, so synchronization or frequency separation may be needed.

#### Typical Applications

Tank and silo level measurement, roll-diameter measurement on winders, web-loop control, pallet and vehicle detection, and clear-object (bottle, film) detection.

### Optical (Photoelectric) Sensors

#### Operating Principle

A photoelectric sensor has an emitter (LED or laser diode, visible red, green, blue, or infrared) and a receiver (photodiode or phototransistor). The output changes when the received light level changes due to a target interrupting or reflecting the beam. Emitted light is typically modulated at a specific frequency so the receiver ignores steady ambient light.

#### Sensing Modes

| Mode | Arrangement | Detects | Notes |
| --- | --- | --- | --- |
| Through-beam | Separate emitter and receiver facing each other | Any opaque object breaking the beam | Longest range and most reliable; requires wiring at both ends |
| Retro-reflective | Emitter/receiver in one housing plus a reflector | Object interrupting the beam to the reflector | Polarized filters help ignore shiny targets |
| Diffuse (proximity) | Emitter/receiver in one housing, no reflector | Light reflected directly from the target | Range depends strongly on target color and surface |
| Background suppression (BGS) | Diffuse with triangulation | Targets within a set distance, ignoring the background | Less sensitive to target color |
| Foreground suppression | Diffuse variant | Objects behind a foreground surface | Used in specialized cases |
| Fiber-optic | Remote sensing head with amplifier | Small parts in tight spaces | Good for harsh or confined locations |

```mermaid
flowchart TD
    A[Photoelectric Sensing Modes] --> B[Through-beam]
    A --> C[Retro-reflective]
    A --> D[Diffuse]
    A --> E[Background suppression]
    A --> F[Fiber-optic]
    B --> B1[Longest range, highest reliability]
    C --> C1[Needs reflector, polarized for shiny targets]
    D --> D1[Range depends on target color]
    E --> E1[Ignores background using triangulation]
    F --> F1[Small parts, tight or harsh spaces]
```

#### Light-ON vs. Dark-ON

- **Light-ON:** The output is active when the receiver sees light (beam not blocked in through-beam mode).
- **Dark-ON:** The output is active when the receiver does not see light (beam blocked).

This selection, usually a switch or wire setting, determines whether the sensor behaves as normally open or normally closed with respect to the target and affects fail-safe design.

#### Excess Gain

Excess gain is the ratio of the received light energy to the minimum energy required to trigger the output:

$$\text{Excess Gain} = \frac{E_{received}}{E_{threshold}}$$

A value of 1 means the sensor is at the threshold. Higher values provide margin against contamination. A common rule of thumb (which varies by environment, so consult the manufacturer's guidance) is:

| Environment | Suggested minimum excess gain |
| --- | --- |
| Clean | 1.5 |
| Slightly dirty | 5 |
| Moderately dirty | 10 |
| Very dirty | 50 or more |

#### Limitations

- Lens contamination (dust, oil, condensation) reduces signal and can cause false outputs.
- In diffuse mode, dark or matte targets reflect less light than white or glossy ones, so the effective range varies.
- Transparent objects (glass, clear film) may not be reliably detected by standard sensors; specialized clear-object sensors are used.
- Strong ambient light or other emitters can interfere, though modulation reduces the risk.
- Laser-type sensors require attention to laser safety class.

#### Typical Applications

Object counting on conveyors, presence detection, registration marks, safety light curtains (with appropriate safety-rated devices), packaging line detection, and color or contrast detection.

### Electrical Output Configurations

Regardless of the sensing principle, discrete proximity sensors share common output configurations that the PLC input module must match.

#### Three-Wire DC Sensors

| Wire color (IEC 60947-5-2) | Function |
| --- | --- |
| Brown | +24 V DC supply |
| Blue | 0 V (common) |
| Black | Output signal |

- **PNP (sourcing):** The output switches the +24 V to the load. Compatible with PLC sinking input modules. Widely used in Europe and increasingly worldwide.
- **NPN (sinking):** The output switches 0 V to the load. Compatible with PLC sourcing input modules. Commonly used in parts of Asia.

**NO (normally open)** outputs are ON when a target is detected. **NC (normally closed)** outputs are OFF when a target is detected. Some sensors offer both, and complementary (antivalent) outputs provide both states for diagnostics.

```mermaid
flowchart LR
    subgraph PNP_Sensor
    P1[+24V Brown] --> P2[Sensor Electronics]
    P2 --> P3[Output Black: switches +24V]
    P2 --> P4[0V Blue]
    end
    P3 --> PLC1[PLC Sinking Input]
    PLC1 --> COM1[Input Common to 0V]
```

#### Analog Outputs

Analog variants provide 0-10 V, 4-20 mA, or digital interfaces such as IO-Link. The 4-20 mA signal supports live-zero fault detection: a reading near 0 mA indicates a broken wire or sensor failure, whereas 0 mA is a valid value in a 0-20 mA scheme.

**Example**

An ultrasonic sensor outputs 4-20 mA over a 200 mm to 2000 mm range. A reading of 12 mA corresponds to:

$$d = 200 + \frac{12 - 4}{20 - 4}\cdot(2000 - 200) = 200 + 0.5 \cdot 1800 = 1100\ \text{mm}$$

#### Scaling in the PLC

A common PLC analog input scaling equation, mapping raw counts to engineering units, is:

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})}\cdot(EU_{max} - EU_{min})$$

The raw count range depends on the input module (for example, 0-27648 is used by some Siemens modules for 0-100% of range, while other vendors use 0-32767 or 0-65535), so verify against the module documentation.

### PLC Integration Example

The following IEC 61131-3 Structured Text example reads a discrete inductive sensor and an analog ultrasonic distance sensor, applies scaling, and uses simple debounce logic.

```iec61131
PROGRAM SensorHandling
VAR
    // Discrete inductive sensor (PNP, NO)
    i_InductivePresence : BOOL;
    // Analog ultrasonic distance raw value (module-specific range)
    i_UltrasonicRaw     : INT;

    // Scaling parameters
    RawMin              : REAL := 0.0;
    RawMax              : REAL := 27648.0;
    DistMin_mm          : REAL := 200.0;
    DistMax_mm          : REAL := 2000.0;

    // Outputs
    Distance_mm         : REAL;
    PartDetected        : BOOL;
    LevelLow            : BOOL;

    // Debounce timer
    tonDebounce         : TON;
END_VAR

// Scale the analog input
Distance_mm := DistMin_mm +
    (INT_TO_REAL(i_UltrasonicRaw) - RawMin) / (RawMax - RawMin)
    * (DistMax_mm - DistMin_mm);

// Debounce the discrete sensor (20 ms)
tonDebounce(IN := i_InductivePresence, PT := T#20ms);
PartDetected := tonDebounce.Q;

// Level-low alarm when the surface is farther than 1500 mm
LevelLow := Distance_mm > 1500.0;
END_PROGRAM
```

Behavior may vary across PLC vendors and runtimes regarding type conversion functions, timer semantics, and analog module scaling.

### Selection Guidelines

```mermaid
flowchart TD
    A[Start: What must be detected?] --> B{Metal target only?}
    B -- Yes --> C{Short range under about 40 mm OK?}
    C -- Yes --> D[Inductive]
    C -- No --> E[Optical or Ultrasonic]
    B -- No --> F{Liquid, powder, or non-metal through a wall?}
    F -- Yes --> G[Capacitive]
    F -- No --> H{Transparent target or dusty, bright environment?}
    H -- Yes --> I[Ultrasonic]
    H -- No --> J{Long range or fast response?}
    J -- Yes --> K[Optical through-beam or retro-reflective]
    J -- No --> L[Optical diffuse or BGS]
```

**Key Points**

- Choose inductive sensors for metal targets in harsh, dirty, oily environments where robustness matters.
- Choose capacitive sensors for level detection of liquids and bulk materials, or detection through non-metallic walls.
- Choose ultrasonic sensors for distance measurement and for transparent or variably colored targets.
- Choose optical sensors for long range, small objects, and high speed, while accounting for contamination.

### Installation and Troubleshooting Considerations

- **Mounting:** Observe minimum spacing between adjacent sensors of the same type to avoid mutual interference. Flush-mounted shielded sensors allow closer spacing than unshielded ones.
- **Cabling:** Route sensor cables away from motor and VFD power cables to reduce electrical noise, and use shielded cable for analog signals.
- **Environmental protection:** Select an appropriate IP rating (for example, IP67) and housing material for washdown, oil, or chemical exposure.
- **Supply and load:** Confirm the load current rating (commonly 100 to 200 mA for DC sensors) and short-circuit and reverse-polarity protection.
- **Commissioning checks:** Verify LED status indicators, confirm PNP/NPN wiring against the PLC input card, and test with the actual target material rather than a standard test plate.
- **Common faults:** False triggering from buildup (capacitive), reduced range from non-ferrous targets (inductive), erratic readings from soft targets or temperature gradients (ultrasonic), and lens contamination or ambient light (optical).

### Conclusion

Inductive, capacitive, ultrasonic, and optical sensors cover the majority of non-contact detection needs in PLC-controlled systems. Each relies on a different physical principle, which determines the target materials it detects, its range, and its susceptibility to environmental effects. Correct selection depends on matching the target properties and environment to the sensor's principle, and correct integration depends on matching the output type and signal scaling to the PLC input module.

**Related Topics**

- PNP and NPN wiring and PLC input module compatibility
- IO-Link communication for smart sensors
- Analog signal conditioning and scaling (4-20 mA, 0-10 V)
- Magnetic and Hall-effect sensors
- Safety light curtains and safety-rated sensing devices
- Vision sensors and machine vision in automation
- Encoders and position feedback devices
- Sensor debouncing, filtering, and noise immunity