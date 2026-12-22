## Photoelectric Sensors

### Introduction

A **photoelectric sensor** (also called a photoeye or optical sensor) detects objects, surfaces, or changes in a surface using a beam of light. An **emitter** transmits light, a **receiver** converts the returning or uninterrupted light into an electrical signal, and an **evaluation circuit** switches an output that a PLC reads on a discrete input. Analog and serial-data variants report distance, intensity, or color.

Photoelectric sensors detect almost any material, including metal, plastic, glass, wood, cardboard, liquids, and packaging film. They offer sensing ranges from fractions of a millimeter to tens of meters, far beyond inductive and capacitive proximity sensors. They are the standard choice for part presence, conveyor tracking, counting, registration, bottle and package detection, and level and position checks.

**Key Points**

- A photoelectric sensor is defined by its **sensing mode** (through-beam, retro-reflective, diffuse, background suppression, and others), which determines range, reliability, and what can be detected.
- **Excess gain** is the design margin that keeps detection reliable as lenses get dirty. Size the sensor against excess gain, not just the catalog range.
- **Light-on** and **dark-on** operation set whether the output is active when light is received or when it is blocked. Choose the one that gives the desired PLC logic and failure behavior.
- Output polarity (PNP or NPN) must match the PLC input type (sinking or sourcing).
- Ranges, response times, and ratings quoted here are typical values. Behavior varies by manufacturer and model, so consult the datasheet.

---

### Operating Principle

#### Emitter

The emitter is an LED or laser diode, often driven in short, high-frequency pulses (**modulated light**). Modulation lets the receiver tell the sensor's own light from ambient light such as sunlight, room lighting, and the light of neighboring sensors.

| Light source | Typical wavelength | Characteristics |
| --- | --- | --- |
| Infrared LED | ~850 to 950 nm | Longest range for an LED sensor, invisible, harder to align, common for through-beam |
| Red LED | ~620 to 680 nm | Visible spot, easy alignment, widely used for diffuse and retro-reflective |
| Green or blue LED | ~450 to 540 nm | Used for contrast, color, and some difficult surfaces |
| White LED | Broadband | Used in color-detecting sensors |
| Red laser diode | ~630 to 670 nm | Small, sharply defined spot, long range, precise positioning, small-object detection |
| Blue laser or UV | ~400 to 470 nm or shorter | Specialty uses such as shiny or glowing materials and luminescence |

#### Receiver and Evaluation

The receiver is typically a photodiode or phototransistor behind a lens. Because it listens only for the emitter's pulse pattern (**synchronous detection**), it can reject steady ambient light and continuous interference. An amplifier and comparator with hysteresis then switch the output when the received signal crosses a threshold. Ambient-light immunity is specified on datasheets (often in the thousands to tens of thousands of lux, varying by model).

#### Beam Geometry

For a beam of divergence angle $\theta$ and starting diameter $D_0$, the spot diameter at distance $d$ is approximately:

$$D \approx D_0 + 2d\tan\left(\frac{\theta}{2}\right)$$

A small spot (laser or focused optics) detects small objects and gives precise switching points. A wide beam tolerates misalignment and detects irregular objects.

---

### Sensing Modes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Photoelectric Sensing Modes (svg_diagram)</text>
<text x="40" y="52" font-weight="bold" fill="currentColor">Through-beam</text>
<rect x="40" y="60" width="100" height="40" rx="5" fill="none" stroke="#888" stroke-width="2" />
<text x="90" y="85" text-anchor="middle" fill="currentColor">Emitter</text>
<rect x="620" y="60" width="100" height="40" rx="5" fill="none" stroke="#888" stroke-width="2" />
<text x="670" y="85" text-anchor="middle" fill="currentColor">Receiver</text>
<line x1="140" y1="80" x2="618" y2="80" stroke="#888" stroke-width="2" marker-end="url(#pa)" />
<rect x="360" y="55" width="40" height="50" fill="none" stroke="#888" stroke-width="2" stroke-dasharray="5,4" />
<text x="380" y="125" text-anchor="middle" fill="currentColor">Object blocks beam</text>
<text x="40" y="152" font-weight="bold" fill="currentColor">Retro-reflective</text>
<rect x="40" y="170" width="100" height="60" rx="5" fill="none" stroke="#888" stroke-width="2" />
<text x="90" y="196" text-anchor="middle" fill="currentColor">Emitter +</text>
<text x="90" y="214" text-anchor="middle" fill="currentColor">Receiver</text>
<line x1="140" y1="188" x2="638" y2="188" stroke="#888" stroke-width="2" marker-end="url(#pa)" />
<line x1="638" y1="212" x2="142" y2="212" stroke="#888" stroke-width="2" marker-end="url(#pa)" />
<rect x="640" y="165" width="20" height="70" fill="none" stroke="#888" stroke-width="2" />
<text x="650" y="255" text-anchor="middle" fill="currentColor">Reflector</text>
<rect x="380" y="175" width="40" height="50" fill="none" stroke="#888" stroke-width="2" stroke-dasharray="5,4" />
<text x="400" y="250" text-anchor="middle" fill="currentColor">Object</text>
<text x="40" y="285" font-weight="bold" fill="currentColor">Diffuse (proximity)</text>
<rect x="40" y="310" width="100" height="60" rx="5" fill="none" stroke="#888" stroke-width="2" />
<text x="90" y="336" text-anchor="middle" fill="currentColor">Emitter +</text>
<text x="90" y="354" text-anchor="middle" fill="currentColor">Receiver</text>
<line x1="140" y1="328" x2="438" y2="328" stroke="#888" stroke-width="2" marker-end="url(#pa)" />
<line x1="438" y1="352" x2="142" y2="352" stroke="#888" stroke-width="2" marker-end="url(#pa)" />
<rect x="440" y="300" width="40" height="80" fill="none" stroke="#888" stroke-width="2" stroke-dasharray="5,4" />
<text x="460" y="402" text-anchor="middle" fill="currentColor">Object reflects light back</text>
</svg>

#### Mode Comparison

| Mode | Typical range (varies by model) | Strengths | Limitations |
| --- | --- | --- | --- |
| Through-beam | Up to tens of meters (long-range models beyond 50 m) | Longest range, highest excess gain, most reliable, detects opaque objects regardless of color or surface | Two devices to mount and wire, alignment required, may not detect transparent objects |
| Retro-reflective | Up to roughly 10 to 15 m (laser variants longer) | One-sided wiring, good range | Shiny objects can cause false returns unless polarized, needs a reflector, reduced range with polarization |
| Diffuse (proximity) | Millimeters to about 1 to 2 m | Single device, no reflector | Range depends strongly on object color, surface, and size, and background objects can trigger it |
| Background suppression (BGS) | Roughly 20 mm to 2 m | Ignores objects beyond a set cutoff distance, much less color-dependent | Shorter range than standard diffuse, sensitive to mounting angle on shiny parts |
| Fiber optic | Short (mm to a few hundred mm) | Tiny sensing heads, tight spaces, high temperature, harsh environments | Needs an amplifier, fragile cable bend limits |

#### Through-Beam

The emitter and receiver face each other. An object that interrupts the beam causes the receiver to lose light. This mode has the greatest excess gain because the light travels one way, so it performs best in dirty, dusty, or foggy environments and for long distances.

- Align the two units so the beam reaches the receiver lens. Many sensors have an alignment LED or bar graph.
- The object must be large enough to block enough of the effective beam. Small objects need a small beam, an aperture mask, a laser, or fiber optics.
- Fully transparent objects (clear glass or film) may only attenuate the beam. Use a high-sensitivity setting, or a sensor designed for transparent objects.

#### Retro-Reflective

A single housing contains the emitter and receiver, and a reflector returns the beam. An object between the sensor and reflector interrupts the returned light.

**Polarized retro-reflective** sensors add polarizing filters to handle shiny targets:

1. The emitter sends light polarized in one plane.
2. A corner-cube reflector rotates the polarization by about 90° as it reflects the light.
3. The receiver filter passes only the rotated polarization.
4. A shiny object (a mirror, polished metal, or glossy film) reflects light without rotating its polarization, so the receiver filter blocks it and the object is correctly seen as an interruption.

Notes:

- Some transparent materials, such as certain shrink wraps and stressed plastic films, can rotate polarization and may produce unreliable results. Test with the actual material.
- Polarizing filters reduce the sensing range compared with non-polarized versions.
- Use reflectors rated for the sensor and mount them squarely. Reflective tape is lower performance than molded reflectors.
- Very close reflectors can saturate some sensors, so respect the minimum distance given in the datasheet.

#### Diffuse (Proximity) Mode

The sensor emits light and detects what the object itself reflects back. The sensing distance is rated against a standard white test target (commonly 90% reflectance). Darker, smaller, or glossier objects return less light and shorten the effective range.

- Use a derating curve from the datasheet for non-white targets.
- Objects in the background that reflect enough light can cause false triggering, which is the motivation for background suppression.
- Shiny or mirror-like objects reflect light away from the receiver unless properly angled. A tilt of roughly 5° to 15° off perpendicular is a common practice for shiny flat surfaces.

**Example: Simplified range derating for dark objects**

For a diffuse sensor with 400 mm range on a 90% white target, a rough estimate of range on a 6% reflectance (black) target uses the simplified model that received signal scales with reflectance and falls with the square of distance:

$$d_{target} \approx d_{white}\sqrt{\frac{\rho_{target}}{0.9}}$$



$$d_{target} \approx 400\sqrt{\frac{0.06}{0.9}} \approx 400 \times 0.26 \approx 103\ \text{mm}$$

**Output:** about 100 mm [Inference: this is a simplified estimate, and real optics, surface texture, and sensor behavior differ]. Use the manufacturer's derating curve for the actual design.

#### Background Suppression and Foreground Suppression

A BGS sensor uses **optical triangulation** to measure where the returning light spot lands on a two-element (near/far) or position-sensitive receiver. If the spot lies on the near side of the set cutoff, the object is detected. If it lies on the far side, the sensor ignores it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 290" width="700" height="290" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Background Suppression by Triangulation (svg_diagram)</text>
<rect x="40" y="70" width="80" height="130" rx="5" fill="none" stroke="#888" stroke-width="2" />
<text x="80" y="125" text-anchor="middle" fill="currentColor">Sensor</text>
<text x="80" y="143" text-anchor="middle" fill="currentColor">(two-element</text>
<text x="80" y="161" text-anchor="middle" fill="currentColor">receiver)</text>
<line x1="120" y1="90" x2="298" y2="90" stroke="#888" stroke-width="2" marker-end="url(#pb)" />
<line x1="304" y1="90" x2="538" y2="90" stroke="#888" stroke-width="2" stroke-dasharray="4,4" marker-end="url(#pb)" />
<line x1="300" y1="60" x2="300" y2="125" stroke="#888" stroke-width="4" />
<text x="300" y="148" text-anchor="middle" fill="currentColor">Target</text>
<text x="300" y="165" text-anchor="middle" fill="currentColor">(inside cutoff)</text>
<line x1="540" y1="60" x2="540" y2="125" stroke="#888" stroke-width="4" />
<text x="540" y="148" text-anchor="middle" fill="currentColor">Background</text>
<text x="540" y="165" text-anchor="middle" fill="currentColor">(beyond cutoff)</text>
<line x1="300" y1="92" x2="122" y2="180" stroke="#888" stroke-width="2" marker-end="url(#pb)" />
<line x1="540" y1="92" x2="122" y2="184" stroke="#888" stroke-width="2" stroke-dasharray="4,4" marker-end="url(#pb)" />
<text x="210" y="238" text-anchor="middle" fill="currentColor">Steep return angle: near element, output switches</text>
<text x="210" y="258" text-anchor="middle" fill="currentColor">Shallow return angle: far element, ignored</text>
</svg>

For a baseline $b$ between the emitter axis and the receiver lens, a receiver focal length $f$, and a spot displacement $x$ on the receiver from its optical axis, the object distance is:

$$d = \frac{f\,b}{x}$$

Practical consequences:

- The cutoff (switching distance) is adjustable by a potentiometer, a multi-turn screw, or teach-in.
- Detection is far less dependent on object color than a standard diffuse sensor, although very dark or very glossy targets can still shift the switching point.
- **Foreground suppression** is the opposite: it ignores objects closer than a set distance (for example, a guide rail or conveyor side) and detects only beyond that distance.
- Orient the sensor so the plane of the emitter-receiver axis is correct for the motion of the object. The datasheet shows the preferred orientation relative to the direction of travel.

#### Fiber Optic Sensors

An amplifier (containing the emitter and receiver) connects to one or two plastic or glass fibers that guide light to the sensing point.

- **Through-beam fibers** (two fibers facing each other) detect small objects and fine features.
- **Diffuse fibers** (a single bundle carrying emit and receive paths) detect objects at short range.
- Plastic fibers are inexpensive and flexible, and can be cut to length. Glass fibers withstand high temperatures and harsh chemicals.
- Fiber sensors suit tight spaces, high-temperature zones, vibration-prone moving machinery, and detection of very small parts.

#### Distance-Measuring Photoelectric Sensors

Some sensors output an analog signal (4–20 mA or 0–10 V) or digital data proportional to distance. Two common principles are:

- **Triangulation** (laser) for short ranges with high precision, as in the formula above.
- **Time of flight (ToF)** for longer ranges. For a measured round-trip time $\Delta t$ at the speed of light $c$:

$$d = \frac{c\,\Delta t}{2}$$

Many industrial sensors measure the **phase shift** $\Delta\varphi$ of a light signal modulated at frequency $f_m$ instead of timing a single pulse:

$$d = \frac{c\,\Delta\varphi}{4\pi f_m}$$

#### Specialty Photoelectric Sensors

| Type | Function |
| --- | --- |
| Color sensor | Compares RGB or spectral content against taught colors |
| Contrast (mark) sensor | Detects print marks and registration marks by reflectance difference |
| Luminescence sensor | Detects fluorescent markers or adhesives with UV excitation |
| Fork (slot) sensor | Through-beam in a U-shaped housing for small parts and edges |
| Clear-object sensor | Optimized to detect transparent glass, PET, and film |
| Wafer and tape sensors | Specialized for semiconductor and label applications |
| Measuring light grids and curtains | Multi-beam arrays for profile, height, and edge measurement. Not safety devices unless certified as such |

---

### Light-On and Dark-On Operation

**Light-on (light-operate, LO)** means the output is active when the receiver sees light. **Dark-on (dark-operate, DO)** means the output is active when the receiver does **not** see light.

| Mode | Object present | Output with light-on | Output with dark-on |
| --- | --- | --- | --- |
| Through-beam | Beam blocked (receiver dark) | OFF | ON |
| Retro-reflective | Beam blocked (receiver dark) | OFF | ON |
| Diffuse or BGS | Light returned (receiver lit) | ON | OFF |

Selection is made by a switch, a teach-in button, a configuration wire (often the white or a pin of the connector), or IO-Link parameterization, depending on the model.

#### Choosing the Logic and Failure Behavior

- The relationship "object present gives output ON" is usually the most intuitive in PLC logic, but it is not always the best choice.
- Consider what the PLC sees when the sensor loses power, the cable breaks, or the emitter fails. In a through-beam setup with dark-on logic, a power loss produces the same OFF signal as "no object", so the failure is hidden. With light-on logic, the same failure produces OFF, which looks like "object present" and can be flagged as a fault if no object is expected for a long period.
- Many designs use a **complementary 4-wire sensor** (one output light-on, one dark-on) or a separate **alarm/stability output** so the PLC can verify sensor health.

---

### Excess Gain and Environmental Margin

**Excess gain** is the ratio of the light energy actually received to the minimum energy required to trigger the output:

$$EG = \frac{\text{received light energy}}{\text{minimum energy required to switch}}$$

At the maximum rated range, $EG \approx 1$. At shorter distances, EG is higher. In a simplified model where energy falls with the inverse square of distance:

$$EG(d) \approx \left(\frac{R}{d}\right)^2$$

where $R$ is the distance at which EG equals 1 and $d$ is the actual distance. Real sensors deviate from this ideal curve because of optics and beam shape, so use the manufacturer's excess gain chart when available.

Typical guidance for the minimum excess gain to design for:

| Environment | Suggested excess gain |
| --- | --- |
| Clean air, no lens contamination | ~1.5 |
| Slightly dirty (light dust, occasional cleaning) | ~5 |
| Moderately dirty (visible film on lenses) | ~10 |
| Very dirty (heavy dust, oil mist, steam) | ~50 |

These values are common industry rules of thumb, and the needed margin depends on the specific application.

**Example: Choosing the mounting distance for a dirty environment**

A through-beam pair is rated for $R = 20\ \text{m}$. The environment is moderately dirty, which calls for $EG \ge 10$.

$$d \le \frac{R}{\sqrt{EG}} = \frac{20}{\sqrt{10}} \approx 6.3\ \text{m}$$

**Output:** mount the pair no more than about 6 m apart for a design margin of 10. If the application requires a longer distance, choose a longer-range sensor, fit lens hoods, or add air-purge accessories.

---

### Timing and Speed

#### Response Time and Switching Frequency

- **Response time** is the delay between the optical event and the output change. It ranges from tens of microseconds for fast sensors to several milliseconds for standard models.
- The **maximum switching frequency** is roughly the inverse of the sum of the on and off response times, and datasheets often quote approximately $1/(2\,t_{resp})$.

$$f_{max} \approx \frac{1}{t_{on} + t_{off}}$$

#### Pulse Width Check

For objects of length $L$ separated by a gap $g$ moving at speed $v$:

$$f_{req} = \frac{v}{L + g}, \qquad t_{object} = \frac{L}{v}, \qquad t_{gap} = \frac{g}{v}$$

**Example**

- $v = 2\ \text{m/s} = 2000\ \text{mm/s}$, $L = 50\ \text{mm}$, $g = 100\ \text{mm}$.
- $f_{req} = 2000 / 150 \approx 13.3\ \text{Hz}$.
- $t_{object} = 50/2000 = 25\ \text{ms}$, and $t_{gap} = 100/2000 = 50\ \text{ms}$.

A sensor with 1 ms response time handles this easily. The limiting factors are then the **PLC input filter** and the **scan time**. As a rule of thumb, the filter time and scan time should be well below the shortest pulse (at most about half of 25 ms in this case). Many PLC input modules ship with default filters of several milliseconds. If pulses are shorter than the scan time, use a high-speed counter input, an interrupt input, or a latching input.

---

### Electrical Interface to a PLC

#### Output Types

| Type | Description |
| --- | --- |
| DC 3-wire (PNP or NPN) | Most common, 10–30 V DC supply (24 V DC standard), transistor output |
| DC 4-wire | Two complementary outputs (light-on and dark-on), useful for diagnostics |
| Relay output | Isolated contact, usable on AC or DC loads, slower and with mechanical life |
| AC/DC universal (relay-based) | Wide voltage range, typical of through-beam or timing-relay sensor families |
| Analog | 0–10 V or 4–20 mA proportional to distance or intensity |
| IO-Link | Switching signal plus a data channel for parameterization, process data (such as signal strength), and diagnostics |
| Push-pull | Output actively drives both high and low, compatible with both PNP and NPN input types on many models |

#### PNP and NPN Compatibility

A **PNP (sourcing)** output switches the positive supply to the signal wire when active, and pairs with a **sinking** PLC input. An **NPN (sinking)** output switches 0 V to the signal wire when active, and pairs with a **sourcing** PLC input. Always check the input module's wiring diagram.

Common DC cable colors (typical industrial convention):

| Wire color | Function |
| --- | --- |
| Brown | +V (24 V DC) |
| Blue | 0 V |
| Black | Output (typically the light-on or NO signal) |
| White | Second output, or a function input such as teach-in or light-on/dark-on select |

Through-beam systems have two units. The emitter needs only power (two wires, sometimes with a test or disable input), and the receiver carries the output.

#### Additional Sensor Functions

- **Timer functions** (on-delay, off-delay, one-shot) built into some sensors can condition the signal before it reaches the PLC.
- **Teach-in** stores the switching threshold or cutoff from a presented object or background.
- **Stability or alarm output** warns when the received signal falls into a marginal range, often from lens contamination or misalignment. This supports predictive maintenance.
- **Test input** (on many through-beam emitters) switches the emitter off so the PLC can confirm the receiver reacts correctly.

---

### Selection

```mermaid
flowchart TD
    A["Define object, distance, environment"] --> B{"Access to both sides of the path?"}
    B -- "Yes" --> C{"Object opaque and large enough to block the beam?"}
    C -- "Yes" --> D["Through-beam sensor, highest reliability"]
    C -- "No, small or transparent" --> E["Fork, laser through-beam, fiber, or clear-object sensor"]
    B -- "No, one side only" --> F{"Shiny objects or long range needed?"}
    F -- "Shiny or long range" --> G["Polarized retro-reflective sensor with reflector"]
    F -- "Object itself reflects" --> H{"Background objects or varying colors?"}
    H -- "Yes" --> I["Background suppression sensor"]
    H -- "No" --> J["Standard diffuse sensor"]
    D --> K["Check excess gain for the environment"]
    E --> K
    G --> K
    I --> K
    J --> K
    K --> L["Choose output type, PNP or NPN, light-on or dark-on, connector"]
    L --> M["Verify response time, ambient light, rating, and temperature"]
```

#### Selection Checklist

| Factor | Question |
| --- | --- |
| Object | Size, color, surface finish, transparency, reflectivity |
| Distance | Range required and variation in position |
| Environment | Dust, steam, oil, sunlight, temperature, washdown |
| Speed | Required switching frequency and pulse width |
| Mounting | Space, one-sided or two-sided access, orientation |
| Output | PNP or NPN, number of outputs, analog or IO-Link |
| Housing | Plastic or stainless steel, IP rating, connector type |
| Light source | Visible for alignment, infrared for range, laser for small objects |

---

### Installation Guidelines

| Topic | Guidance |
| --- | --- |
| Alignment | Use the alignment indicator, and secure the mount against vibration. A small angular error is amplified over long distances |
| Lens orientation | Mount lenses facing sideways or downward where possible to reduce dust accumulation |
| Sunlight and ambient light | Avoid pointing the receiver at the sun or strong lamps, and use hoods or shields if needed |
| Retro-reflective | Keep the reflector clean and perpendicular, respect the minimum distance, and test with the real product |
| Diffuse and BGS | Check orientation relative to the motion direction, and tilt slightly for glossy targets |
| Sensor-to-sensor spacing | Keep spacing per the datasheet, or stagger and cross-orient adjacent pairs to prevent optical crosstalk. Some sensors have interference-protection settings |
| Cabling | Separate from motor and VFD power cables, use shielded cable for long runs |
| Protection | Use protective brackets in impact areas, and select a rating (such as IP67 or IP69K) that suits the washdown |
| Cleaning | Wipe lenses with a soft, non-abrasive cloth, and avoid solvents that can damage plastic lenses |
| Laser safety | Follow the laser class marking, and avoid directing the beam at eyes or mirror-like surfaces |

---

### PLC Programming Examples

#### Example 1: Conveyor Jam Detection (Diffuse Sensor, Light-On)

A diffuse sensor is TRUE when a part is in front of it. If a part stays in front of the sensor while the conveyor runs for too long, the program latches a jam alarm.

```iecst
PROGRAM JamDetection
VAR
    xPartPresent  AT %IX0.0 : BOOL;   // PNP diffuse sensor, light-on: TRUE when part present
    xConveyorRun  AT %IX0.1 : BOOL;   // Conveyor running feedback
    xAlarmReset   AT %IX0.2 : BOOL;   // Reset pushbutton
    xJamAlarm     AT %QX0.0 : BOOL;   // Jam indicator

    tonJam        : TON;
    xJamLatched   : BOOL;
END_VAR

// A part continuously present while the conveyor runs indicates a jam
tonJam(IN := xPartPresent AND xConveyorRun, PT := T#5s);

IF tonJam.Q THEN
    xJamLatched := TRUE;
END_IF;

IF xAlarmReset THEN
    xJamLatched := FALSE;
END_IF;

xJamAlarm := xJamLatched;
END_PROGRAM
```

**Output:** `xJamAlarm` latches TRUE after 5 s of continuous part presence while the conveyor runs, and clears when `xAlarmReset` is pressed with the condition removed. Choose the timer value from the longest legitimate part dwell time.

#### Example 2: Bidirectional Counting with Two Through-Beam Sensors

Two through-beam sensors, A and B, are mounted a short distance apart along a path. The sequence in which they are blocked indicates direction. Both are wired so that the input is TRUE when the beam is blocked (dark-on).

```iecst
PROGRAM DirectionalCounter
VAR
    xBeamA       AT %IX0.3 : BOOL;   // TRUE when beam A is blocked
    xBeamB       AT %IX0.4 : BOOL;   // TRUE when beam B is blocked
    xResetCount  AT %IX0.5 : BOOL;

    tonA         : TON;
    tonB         : TON;
    rtA          : R_TRIG;
    ctrNet       : CTUD;
    iNetCount    : INT;
END_VAR

// Debounce both channels (ignore pulses shorter than 3 ms)
tonA(IN := xBeamA, PT := T#3ms);
tonB(IN := xBeamB, PT := T#3ms);

// One-scan pulse when beam A becomes blocked
rtA(CLK := tonA.Q);

// If B is already blocked when A becomes blocked, the object moves from B to A
ctrNet(CU := rtA.Q AND NOT tonB.Q,
       CD := rtA.Q AND tonB.Q,
       R  := xResetCount,
       LD := FALSE,
       PV := 1000);

iNetCount := ctrNet.CV;
END_PROGRAM
```

**Output:** the counter increments when an object enters from the B side to the A side with A blocked first, and decrements for the opposite direction, so `iNetCount` tracks the net number of objects. The sensor spacing must be smaller than the shortest object so both beams overlap during transit, and larger than the sensor's switching skew. The logic is a simplified direction scheme, so test it with the real object sizes and speeds.

#### Example 3: Sensor Health and Contamination Monitoring

A through-beam receiver in light-on mode supplies a "beam clear" signal and a stability output. The program flags a blocked or failed beam, and warns when the signal margin is low.

```iecst
PROGRAM SensorHealth
VAR
    xBeamClear     AT %IX1.0 : BOOL;   // TRUE when the receiver sees light
    xLowMargin     AT %IX1.1 : BOOL;   // Stability/alarm output, TRUE when margin is low
    xWarnReset     AT %IX1.2 : BOOL;

    tonLongDark    : TON;
    tonMarginal    : TON;
    xBeamFault     : BOOL;
    xCleanWarning  : BOOL;
END_VAR

// Beam dark longer than any legitimate part indicates a blockage, misalignment, or failure
tonLongDark(IN := NOT xBeamClear, PT := T#10s);
xBeamFault := tonLongDark.Q;

// Persistent low-margin condition: request lens cleaning
tonMarginal(IN := xLowMargin, PT := T#2s);

IF tonMarginal.Q THEN
    xCleanWarning := TRUE;
END_IF;

IF xWarnReset AND NOT xLowMargin THEN
    xCleanWarning := FALSE;
END_IF;
END_PROGRAM
```

**Output:** `xBeamFault` is TRUE if the receiver is dark for 10 s, covering power loss, cable break, or a permanently blocked path. `xCleanWarning` latches after a sustained low-margin signal so maintenance can clean lenses before detection fails. Set the timer values from the longest normal dark time and the allowed response to marginal conditions.

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| No detection | Misalignment, wrong supply voltage, object outside range, wrong mode | Realign, check voltage at the sensor, check range and logic setting |
| Output always active | Background object reflecting light (diffuse), reflector too close, light-on/dark-on set wrongly, wiring short | Use BGS or reduce sensitivity, check reflector distance, verify mode |
| Output never active | Dirty lenses, insufficient excess gain, dark or glossy target | Clean lenses, increase excess gain, use a more suitable mode or sensor |
| Intermittent switching | Object near the switching threshold, vibration, contaminated optics, electrical noise | Increase excess gain, secure the mounting, clean, improve cable routing |
| Shiny object not detected (retro-reflective) | Non-polarized sensor, wrong angle | Use a polarized sensor, adjust the angle |
| Transparent object not detected | Insufficient attenuation | Use a clear-object sensor, increase sensitivity, or use a different mode |
| False triggers in sunlight | Strong ambient light on the receiver | Add shielding, reposition, or choose a sensor with better ambient-light immunity |
| Two sensors interfere | Optical crosstalk | Increase separation, alternate orientation, or use interference-protected models |
| PLC misses short pulses | Input filter or scan time too slow | Reduce filter time, use a high-speed or interrupt input |
| Wrong logic at the PLC | PNP/NPN mismatch, or light-on/dark-on mix-up | Match polarity to the input module, verify the mode with a test object |
| Range shorter than catalog | Object color or finish, polarizing filter, dirt | Use the derating curve, clean, or choose a longer-range model |

---

### Safety Considerations

- Standard photoelectric sensors are **not** safety devices. Do not use them as the sole protection for personnel, access guarding, or emergency stop functions.
- For personnel protection, use certified **safety light curtains or safety photoelectric sensors** (devices designed to IEC 61496, with the appropriate type and performance level), connected to a safety relay or safety PLC with the required diagnostic coverage.
- **Laser-based sensors** carry a laser class (commonly Class 1 or Class 2 for industrial sensors). Follow the IEC 60825-1 labeling, and do not stare into the beam or direct it at people.
- In potentially explosive atmospheres, use sensors with the appropriate hazardous-area certification and follow the applicable codes.
- Lock out and tag out machinery before adjusting or replacing sensors in moving equipment.

---

**Conclusion**

Photoelectric sensors provide non-contact detection of nearly any material over a wide range of distances. The sensing mode sets the trade-off between range and convenience: through-beam for maximum reliability and range, retro-reflective for one-sided mounting, diffuse for simple installation, background suppression for controlled detection distance, and fiber optic or laser variants for small parts and tight spaces. Reliable operation comes from sizing against excess gain for the environment, selecting light-on or dark-on logic for the desired failure behavior, matching output polarity to the PLC input, verifying that the PLC can see the shortest pulse, and monitoring sensor health in the program.

### Related Topics

**Related Topics**

- Inductive and capacitive proximity sensors
- Ultrasonic, radar, and laser distance sensors
- Light curtains and safety photoelectric devices
- Color, contrast, and luminescence sensors
- Machine vision and smart cameras
- Sinking and sourcing discrete input modules
- High-speed counter and interrupt inputs
- IO-Link sensor integration and parameterization
- Analog input scaling for distance sensors
- Sensor wiring practices, shielding, and EMC