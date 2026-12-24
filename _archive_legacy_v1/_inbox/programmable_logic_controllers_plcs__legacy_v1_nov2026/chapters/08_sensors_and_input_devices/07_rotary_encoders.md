## Rotary Encoders

### Introduction

A **rotary encoder** is an electromechanical sensor that converts the angular position or motion of a shaft into an electrical signal. A PLC reads this signal on a high-speed counter input, a dedicated encoder or positioning module, or over a fieldbus. Rotary encoders provide feedback for position control, speed control, length and distance measurement, synchronization, indexing, and motion coordination.

Two fundamental families exist:

- **Incremental encoders** output a stream of pulses as the shaft rotates. The controller counts the pulses to track position relative to a starting point, and measures pulse frequency to determine speed.
- **Absolute encoders** output a unique digital code for every shaft position. Position is known immediately at power-up, with no need to reference or home the axis.

Encoders are further classified by sensing technology (optical, magnetic, capacitive, inductive), by mechanical form (shaft, hollow shaft, blind hollow shaft, kit or bearingless), and by electrical interface (HTL, TTL/RS-422, sin/cos analog, SSI, BiSS, EnDat, fieldbus).

**Key Points**

- **Resolution** is the number of pulses per revolution (PPR) for incremental encoders, or the number of bits per revolution for absolute encoders.
- **Quadrature decoding** of channels A and B yields direction and up to four times the base PPR.
- An incremental encoder loses its position reference on power loss unless it is homed. An absolute encoder retains position, and a **multi-turn** absolute encoder also retains the number of revolutions.
- The encoder's **output electronics** (HTL, TTL, RS-422 differential, open collector) and the **maximum frequency** of the PLC input must be matched, or pulses will be lost.
- Cabling, shielding, and grounding strongly affect signal integrity, especially at high frequency or over long distances.
- Specifications, speeds, and ratings quoted here are typical values. Behavior varies by manufacturer and model, so consult the datasheet.

---

### Encoder Types and Operating Principles

#### Incremental Encoders

An incremental encoder generates pulses on two channels, **A** and **B**, offset by 90 electrical degrees (a **quadrature** signal). Most also provide a third channel, **Z** (also called the index, reference, or zero pulse), which gives one pulse per revolution at a fixed mechanical angle.

The quadrature phase relationship encodes direction:

- With A leading B, the shaft rotates in one direction (conventionally clockwise when viewed from the shaft end, but this is manufacturer-defined).
- With B leading A, the shaft rotates in the opposite direction.

(svg_diagram) of the quadrature relationship:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<text x="360" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Incremental Encoder Quadrature Signals (svg_diagram)</text>
<text x="30" y="75" fill="currentColor">Channel A</text>
<polyline points="110,90 110,60 170,60 170,90 230,90 230,60 290,60 290,90 350,90 350,60 410,60 410,90 470,90 470,60 530,60 530,90 590,90 590,60 650,60 650,90" fill="none" stroke="#888" stroke-width="2" />
<text x="30" y="155" fill="currentColor">Channel B</text>
<polyline points="110,170 140,170 140,140 200,140 200,170 260,170 260,140 320,140 320,170 380,170 380,140 440,140 440,170 500,170 500,140 560,140 560,170 620,170 620,140 680,140" fill="none" stroke="#888" stroke-width="2" />
<text x="30" y="235" fill="currentColor">Channel Z</text>
<polyline points="110,250 340,250 340,220 370,220 370,250 680,250" fill="none" stroke="#888" stroke-width="2" />
<line x1="110" y1="100" x2="110" y2="262" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<line x1="140" y1="100" x2="140" y2="262" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<line x1="170" y1="100" x2="170" y2="262" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<line x1="200" y1="100" x2="200" y2="262" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<text x="360" y="285" text-anchor="middle" fill="currentColor">A leads B by 90 degrees: one direction. B leads A: the opposite direction</text>
</svg>

**Sensing technology.** In an optical incremental encoder, an LED shines through a slotted or patterned code disc onto photodetectors. A magnetic encoder uses a multi-pole magnetic ring or disc and Hall or magnetoresistive elements.

**Resolution.** The base resolution is the **PPR** (pulses per revolution per channel). The angular resolution of one pulse is:

$$\theta_{pulse} = \frac{360^\circ}{PPR}$$

With 4x quadrature decoding, every edge of both channels is counted:

$$\text{Counts per revolution} = 4 \times PPR$$



$$\theta_{count} = \frac{360^\circ}{4 \times PPR}$$

**Example: Resolution of a 1024 PPR encoder**

- Counts per revolution (4x): $4 \times 1024 = 4096$.
- Angular resolution per count: $360^\circ / 4096 \approx 0.0879^\circ$.

**Output:** each PLC count represents about 0.088° of shaft rotation, so one revolution produces 4096 counts.

**Decoding modes.**

| Mode | Counts per period | Notes |
| --- | --- | --- |
| 1x | 1 | Counts one edge of one channel, with direction from the other channel |
| 2x | 2 | Counts both edges of channel A |
| 4x | 4 | Counts both edges of A and B, highest resolution |

#### Absolute Encoders

An absolute encoder reads a code pattern with multiple tracks, so each angular position corresponds to a unique binary or Gray code word.

**Single-turn absolute encoders** give a unique value over one revolution. They are specified by bits per revolution $n$, so the number of positions is:

$$N_{positions} = 2^{n}$$



$$\theta_{res} = \frac{360^\circ}{2^{n}}$$

**Multi-turn absolute encoders** also count revolutions, using geared code discs or a magnetic Wiegand-wire or battery-backed counter. Total resolution is the single-turn bits plus the multi-turn bits:

$$N_{total} = 2^{\,n_{ST} + n_{MT}}$$

**Example: A 13-bit single-turn, 12-bit multi-turn encoder**

- Positions per revolution: $2^{13} = 8192$.
- Revolutions tracked: $2^{12} = 4096$.
- Total unique positions: $2^{25} = 33\,554\,432$.
- Angular resolution: $360^\circ / 8192 \approx 0.0439^\circ$.

**Output:** the encoder reports a unique position over 4096 revolutions, with a step of about 0.044°.

**Gray code.** Many optical absolute encoders use Gray code, in which only one bit changes between adjacent positions. This avoids large read errors at code transitions that could occur with plain binary. The conversion from Gray code to binary is performed by the encoder electronics or by the controller. The binary-from-Gray conversion is:

$$b_{n-1} = g_{n-1}, \qquad b_i = b_{i+1} \oplus g_i \quad (i = n-2, \ldots, 0)$$

where $g$ are the Gray bits, $b$ the binary bits, and $\oplus$ is the exclusive-OR.

#### Comparison: Incremental Versus Absolute

| Criterion | Incremental | Absolute |
| --- | --- | --- |
| Output | Pulse trains A, B, Z | Digital word (SSI, BiSS, fieldbus) or analog |
| Position at power-up | Unknown, needs homing | Known immediately |
| Position after power loss | Lost | Retained (multi-turn types retain turns) |
| Resolution | PPR, commonly 1 to 100 000 or more | Bits per revolution, commonly 10 to 25 or more |
| Interface to PLC | High-speed counter input or encoder module | Serial or fieldbus interface, or an analog input |
| Wiring | Few conductors, simple | More conductors, or a bus connection |
| Cost | Generally lower | Generally higher |
| Typical use | Speed control, conveyors, drives, length measurement | Positioning axes, robotics, cranes, valves, machine tools |

#### Other Forms of Rotary Position Feedback

| Type | Principle | Notes |
| --- | --- | --- |
| **Resolver** | Rotary transformer producing sine and cosine envelopes | Very robust, high temperature and vibration tolerance, needs a resolver-to-digital converter |
| **Sin/cos encoder** | Analog sinusoidal outputs, interpolated electronically | Very high effective resolution from a modest line count |
| **Potentiometric rotary sensor** | Resistive track with a wiper | Simple analog position, wear-limited |
| **Magnetic angle sensor (Hall, AMR)** | A magnet on the shaft end over a chip | Compact, tolerant of dust and moisture, lower precision than top optical types |
| **Inductive rotary encoder** | Eddy-current or transformer coupling over a scale | Robust against contamination |
| **Hand-wheel or manual pulse generator (MPG)** | Incremental encoder with detent | Operator jog input |

---

### Mechanical Construction

| Form | Description | Typical use |
| --- | --- | --- |
| **Solid (through) shaft** | Shaft extends from the housing, coupled to the machine shaft | Most common, needs a flexible coupling |
| **Hollow shaft (through-bore)** | Slips over the machine shaft, secured with a clamp, torque stop pin or spring plate | Saves space, avoids coupling |
| **Blind hollow shaft** | Hollow shaft open on one side | End-of-shaft mounting |
| **Kit or bearingless** | Disc and reader mounted separately into the machine | Motors, compact drives |
| **Measuring wheel type** | Encoder with a wheel in contact with a surface | Length measurement on conveyors and webs |
| **Heavy-duty (hub-shaft)** | Large bearings, reinforced housing | Steel mills, paper machines, cranes |

#### Flange and Mounting Styles

| Style | Notes |
| --- | --- |
| **Servo flange (synchro)** | Clamped by three clamp cleats on a circular pilot |
| **Clamp flange** | Round flange with a clamping groove |
| **Square flange** | Bolted square mounting plate |
| **Foot-mounted** | Foot brackets for heavy-duty types |
| **Hollow-shaft with torque stop** | Stator coupling restrains rotation of the housing |

Housing diameters of 36, 40, 58, 63.5, 80, and 100 mm are common, with shaft diameters from about 4 mm to 15 mm or larger for solid shafts.

#### Couplings and Shaft Loads

Misalignment between the machine shaft and a solid-shaft encoder induces bearing loads, wear, and angular error. Use a **flexible coupling** (bellows, spring, or disc type) to absorb axial, radial, and angular misalignment. Observe the encoder's permissible axial and radial shaft loads and its maximum mechanical speed.

- Do not rigidly couple a solid-shaft encoder to a machine shaft.
- Do not strike or press the shaft or the disc. Optical discs are fragile.
- Torque stop pins for hollow shafts must allow some play so thermal growth does not stress the bearings.

---

### Electrical Interfaces for Incremental Encoders

#### Output Circuit Types

| Output | Signal levels | Characteristics |
| --- | --- | --- |
| **TTL / RS-422 (line driver)** | 0 to 5 V, differential (A, /A, B, /B, Z, /Z) | High noise immunity, long cables (tens to hundreds of meters), high frequency (hundreds of kHz to MHz). Requires a differential receiver |
| **HTL (push-pull)** | Supply-level swing, typically 10 to 30 V | Direct connection to 24 V PLC inputs, good noise immunity, moderate frequency |
| **Open collector (NPN or PNP)** | Switches to 0 V (NPN) or to +V (PNP), needs a pull-up or pull-down | Simple, lower frequency limit, long cable edges are slow |
| **Sin/cos 1 Vpp** | 1 V peak-to-peak analog sine and cosine | Very high resolution via interpolation, needs an interpolating input module |
| **Sin/cos 11 µApp** | Current-mode sine and cosine | Used in some drive applications |

Differential (complementary) signals (A and its inverse /A) allow the receiver to reject common-mode noise, which is why RS-422 and HTL differential versions are preferred for long cables and noisy environments.

#### Frequency and Speed Limits

The output frequency of channel A depends on shaft speed $n$ (rpm) and resolution (PPR):

$$f_A = \frac{PPR \cdot n}{60}$$

The effective count rate with 4x decoding is:

$$f_{count} = 4 f_A = \frac{4 \cdot PPR \cdot n}{60}$$

**Example: Required counter frequency**

A 2048 PPR encoder on a shaft running at 3000 rpm:

$$f_A = \frac{2048 \times 3000}{60} = 102\,400\ \text{Hz} = 102.4\ \text{kHz}$$



$$f_{count} = 4 \times 102.4 = 409.6\ \text{kHz}$$

**Output:** the PLC counter input must handle at least 102.4 kHz per channel, and a 4x decode requires a counting rate of about 410 kHz. A standard 24 V PLC input with a filter of a few milliseconds cannot do this. A dedicated high-speed counter input, rated for the frequency, is required. Allow at least 20 to 30% margin above the maximum frequency, and confirm the module's quadrature and 4x ratings on the datasheet.

The encoder's own **maximum output frequency** and its **mechanical speed limit** must also exceed the application's requirement.

#### Cable Length and Frequency

Signal rise time degrades with cable capacitance, so the practical combination of frequency and cable length is limited, especially for open-collector and HTL outputs. Differential RS-422 outputs support much longer cables at high frequency. [Inference: typical figures are tens of meters for HTL at tens of kHz, and over 100 m for RS-422 at hundreds of kHz, but exact limits depend on the encoder, cable, and receiver, so use the datasheet.]

#### Typical Incremental Encoder Wiring

| Signal | Typical function |
| --- | --- |
| +V (Ub) | Supply (5 V for TTL, 10 to 30 V for HTL) |
| 0 V (GND) | Supply common |
| A, /A | Channel A and its complement |
| B, /B | Channel B and its complement |
| Z, /Z | Index pulse and its complement |
| Shield | Connected to ground per the datasheet |

Wire colors and pin assignments differ by manufacturer, so verify against the encoder's connection table.

---

### Electrical Interfaces for Absolute Encoders

| Interface | Type | Notes |
| --- | --- | --- |
| **Parallel** | One wire per bit | Simple, many conductors, used mainly on short runs and small word lengths |
| **SSI (Synchronous Serial Interface)** | Clock and data, RS-422 differential | The controller sends a clock burst, the encoder returns the position word synchronously. Widely supported, typically Gray or binary coded |
| **BiSS (BiSS-B, BiSS-C)** | Open-source bidirectional serial | Faster than SSI, supports bidirectional communication and diagnostics |
| **EnDat (Heidenhain)** | Bidirectional digital serial | Position plus parameters and diagnostics |
| **HIPERFACE (SICK)** | Analog sin/cos plus serial | Common in servo drives |
| **Analog (4–20 mA, 0–10 V)** | Position as a proportional analog signal | Simple, limited resolution and accuracy |
| **Fieldbus (PROFIBUS, PROFINET, EtherNet/IP, EtherCAT, CANopen, DeviceNet, Modbus)** | Network interface | Direct connection to PLC networks, supports configuration and diagnostics. Many follow the PROFIdrive or encoder profiles |
| **IO-Link** | Point-to-point sensor interface | Position data and parameterization through the sensor master |

#### SSI Data Transfer

In SSI, the controller (master) sends a clock train, and the encoder shifts out the position word on the data line, most significant bit first. The word is latched on the first clock edge. For an encoder with $n$ data bits, the master sends $n$ (or $n+1$) clock pulses.

The SSI clock rate and cable length are linked, because the data delay grows with the cable. Typical clock frequencies range from about 100 kHz to 1 MHz, with lower frequencies required on longer cables. [Inference: exact limits depend on the encoder and the cable, so verify with the datasheet.]

The **update time** of the position value, with one word read per cycle, is:

$$t_{read} = \frac{N_{bits}}{f_{clk}} + t_{pause}$$

**Example:** a 25-bit SSI word read at $f_{clk} = 500\ \text{kHz}$ with a $t_{pause} = 20\ \mu\text{s}$ monoflop time:

$$t_{read} = \frac{25}{500\,000} + 20 \times 10^{-6} = 50\ \mu\text{s} + 20\ \mu\text{s} = 70\ \mu\text{s}$$

**Output:** one position word is read in about 70 µs, which allows a maximum update rate near 14 kHz, though real systems add module processing and scan delays.

---

### Resolution, Accuracy, and Related Specifications

| Term | Meaning |
| --- | --- |
| **Resolution** | The smallest position change the encoder can report (PPR, or bits per revolution) |
| **Accuracy** | The maximum deviation between the reported and the true angle, commonly stated in arc-seconds, arc-minutes, or degrees. It is not the same as resolution |
| **Repeatability** | Variation in the reported position when returning to the same true angle |
| **Interpolation error** | Error from the electronic subdivision of sin/cos signals |
| **Maximum mechanical speed** | The highest shaft speed for the bearings and disc |
| **Maximum output frequency** | The highest pulse or data rate the electronics can deliver |
| **Moment of inertia** | Rotor inertia, which matters in high-dynamic servo applications |
| **Starting torque** | Torque needed to start shaft rotation, which is influenced by shaft seals |
| **Shaft load rating** | Maximum allowed axial and radial load |
| **Protection class** | IP rating of the housing and the shaft seal |
| **Operating temperature and shock and vibration ratings** | Environmental limits |

A **higher resolution does not guarantee higher accuracy**. Mechanical errors (disc eccentricity, bearing play, coupling backlash, and misalignment) set the practical accuracy.

---

### Position, Speed, and Distance Calculations

#### Position from Counts

For an incremental encoder with $4 \times PPR$ counts per revolution, the shaft angle is:

$$\theta = \frac{N_{counts}}{4 \cdot PPR} \times 360^\circ$$

#### Linear Position Through a Mechanism

With a mechanism that moves a distance $D$ per shaft revolution (a lead screw pitch, a drive roller circumference, or a gear and rack), the linear position is:

$$x = \frac{N_{counts}}{4 \cdot PPR} \times D$$

**Example: Length measurement with a measuring wheel**

A measuring wheel of circumference $D = 200\ \text{mm}$ is fitted to a 500 PPR encoder with 4x decoding. The counter reads 25 000 counts.

$$\text{Distance per count} = \frac{200}{4 \times 500} = 0.1\ \text{mm}$$



$$x = 25\,000 \times 0.1\ \text{mm} = 2500\ \text{mm} = 2.5\ \text{m}$$

**Output:** the measured length is 2.5 m, with a resolution of 0.1 mm per count. Wheel slip, wear, and surface variation limit the real accuracy, so calibrate the wheel against a reference length.

#### Speed from Pulse Frequency (Frequency Method)

When the PLC measures the pulse frequency $f_A$ over a gate time $T_g$ (counting $\Delta N$ pulses on channel A):

$$n = \frac{60 \cdot \Delta N}{PPR \cdot T_g}\ \text{rpm}$$

Speed resolution for one pulse of count difference is:

$$\Delta n_{res} = \frac{60}{PPR \cdot T_g}$$

**Example:** a 1024 PPR encoder, with a gate time of 100 ms:

$$\Delta n_{res} = \frac{60}{1024 \times 0.1} \approx 0.586\ \text{rpm}$$

**Output:** the speed is measured in steps of about 0.59 rpm. If $\Delta N = 8530$ counts of channel A edges (1x) are counted in 100 ms:

$$n = \frac{60 \times 8530}{1024 \times 0.1} \approx 4998\ \text{rpm}$$

#### Speed from Pulse Period (Period Method)

At low speeds, counting pulses in a fixed gate gives poor resolution. Measuring the **time between pulses** $T_p$ gives better resolution:

$$n = \frac{60}{PPR \cdot T_p}\ \text{rpm}$$

Many high-speed counter modules offer both methods, or a combined (M/T) method that adapts the gate to the pulse train. Choose the frequency method for high speeds and the period method for low speeds.

#### Scaling to Engineering Units in the PLC

A general linear scaling from counts to engineering units uses a scale factor $k$:

$$EU = k \cdot N_{counts} + EU_{offset}$$



$$k = \frac{D}{4 \cdot PPR}$$

For absolute encoders with a position word $P$ and a total range of $2^{n}$ steps:

$$EU = EU_{min} + \frac{P}{2^{n} - 1}\,(EU_{max} - EU_{min})$$



---

### Homing and Reference Handling

An incremental encoder gives only relative position, so the controller establishes an absolute reference through a **homing sequence**:

1. Move the axis toward a **home (reference) switch**, commonly an inductive proximity sensor or limit switch.
2. Detect the home switch edge.
3. Optionally continue to the next **Z (index) pulse** for a precise, repeatable reference.
4. Latch the counter value at that event, or reset the counter to a defined offset.

Using the Z pulse after the home switch gives repeatability at the level of the encoder resolution, because the switch alone is limited by its own switching repeatability.

Absolute encoders avoid homing, but the machine still needs a **zero offset** (a stored value mapping the encoder's reading to the machine's zero position) and, for multi-turn encoders, a procedure for the encoder's range rollover.

---

### Selection

```mermaid
flowchart TD
    A["Define the task: position, speed, length or sync"] --> B{"Position needed immediately at power-up?"}
    B -- "Yes" --> C{"More than one revolution of travel?"}
    C -- "Yes" --> D["Multi-turn absolute encoder"]
    C -- "No" --> E["Single-turn absolute encoder"]
    B -- "No" --> F["Incremental encoder"]
    D --> G{"Interface to the PLC"}
    E --> G
    G --> H["SSI / BiSS: dedicated module. Fieldbus: network interface. Analog: analog input"]
    F --> I{"Cable length, noise and frequency?"}
    I -- "Long cable or noisy, high frequency" --> J["RS-422 / TTL differential, high-speed counter or encoder module"]
    I -- "Moderate, 24 V system" --> K["HTL push-pull, high-speed counter input"]
    H --> L["Choose mechanical form: shaft, hollow shaft, kit, measuring wheel"]
    J --> L
    K --> L
    L --> M["Verify resolution, accuracy, speed, frequency, IP rating and shaft load"]
```

#### Selection Checklist

| Factor | Question |
| --- | --- |
| Measurement | Position, speed, or both. Absolute position needed at power-up |
| Resolution | Required resolution at the load, after gear ratios or lead screws |
| Accuracy | Required accuracy, and whether mechanical errors dominate |
| Speed | Maximum shaft speed and resulting pulse frequency |
| Interface | Compatibility with the PLC module (HTL, TTL, sin/cos, SSI, BiSS, fieldbus) |
| Supply | Voltage range, current, and the PLC encoder supply capability |
| Mechanical | Shaft or hollow shaft, size, flange, available space, coupling |
| Environment | Temperature, shock and vibration, dust, moisture, washdown, IP rating |
| Cable | Length, shielding, and connector type (M12, M23, cable gland) |
| Safety | Whether the encoder is part of a safety function that requires a certified safe encoder |
| Redundancy | Whether dual encoders or a second channel are needed for diagnostics |

---

### Installation Guidelines

| Topic | Guidance |
| --- | --- |
| Coupling | Use a flexible coupling for solid shafts, and align the shafts as closely as possible |
| Hollow shaft mounting | Fit the stator coupling or torque pin without stressing the housing. Allow for thermal growth |
| Shaft loads | Stay within the permitted axial and radial loads, and avoid belts or gears directly on the encoder shaft |
| Shock and vibration | Mount rigidly, and avoid hammering the shaft or the housing |
| Cable routing | Separate encoder cables from motor, VFD, and power cables. Cross power cables at right angles when crossing is unavoidable |
| Shielding | Use twisted-pair, shielded cable. Connect the shield according to the manufacturer's and the PLC module's guidance, typically at the controller end, and 360° at the connector |
| Grounding | Avoid ground loops, and keep the encoder housing's connection to the machine ground consistent with the shield strategy |
| Power supply | Provide a stable supply within tolerance, and compensate for voltage drop on long cables where a sense line is available |
| Cable length | Observe the maximum length for the output type and frequency |
| Termination | Terminate differential RS-422 lines at the receiver as the module requires |
| Ingress protection | Seal the connector or gland, and verify the IP rating for washdown |
| Static discharge | Handle open optical encoders with care, since the disc and electronics are delicate |

---

### PLC Interface and Programming

#### Interface Options

| Option | Notes |
| --- | --- |
| **High-speed counter (HSC) input** | Built into the CPU or a counter module. Supports A/B quadrature, direction, and sometimes Z. Check the maximum frequency and input type |
| **Encoder or positioning module** | Handles TTL or HTL, SSI, or sin/cos, with latching, compare outputs, and gating |
| **SSI or BiSS module** | Reads absolute position over a serial link |
| **Fieldbus encoder** | The encoder is a network node and the position value arrives in process data |
| **Analog input** | For analog-output encoders, using the scaling from the analog module |
| **Drive or servo feedback** | The drive reads the encoder and sends position to the PLC over a motion network |

Standard digital inputs and the program scan are not suited to counting encoder pulses above a few hundred Hz, because each pulse must be seen during a scan or the input filter must be passed. Use the hardware counter whenever the pulse rate approaches or exceeds the scan rate.

#### Example 1: Scaling Counts to Position and Detecting Direction (Structured Text)

A hardware counter provides a signed 32-bit count of quadrature (4x) pulses. The program converts the count to millimeters, derives the speed from successive samples, and reports direction.

```iecst
PROGRAM EncoderPosition
VAR
    diCount        AT %ID0 : DINT;      // Signed count from the high-speed counter module
    rPPR           : REAL := 1000.0;     // Encoder pulses per revolution
    rDistPerRevMm  : REAL := 50.0;       // Linear travel per shaft revolution, in mm
    rCountsPerRev  : REAL;
    rMmPerCount    : REAL;
    rPositionMm    : REAL;
    rOffsetMm      : REAL := 0.0;        // Home offset

    diPrevCount    : DINT;
    tonSample      : TON;
    diDelta        : DINT;
    rSpeedMmPerS   : REAL;
    rSampleTimeS   : REAL := 0.1;        // 100 ms sample period
    xMovingForward : BOOL;
    xMovingReverse : BOOL;
    xStopped       : BOOL;
END_VAR

// Scale factors for 4x quadrature decoding
rCountsPerRev := 4.0 * rPPR;
rMmPerCount   := rDistPerRevMm / rCountsPerRev;

// Position in millimeters
rPositionMm := DINT_TO_REAL(diCount) * rMmPerCount + rOffsetMm;

// Speed sampling every 100 ms
tonSample(IN := NOT tonSample.Q, PT := T#100ms);

IF tonSample.Q THEN
    diDelta        := diCount - diPrevCount;
    diPrevCount    := diCount;
    rSpeedMmPerS   := DINT_TO_REAL(diDelta) * rMmPerCount / rSampleTimeS;

    xMovingForward := diDelta > 0;
    xMovingReverse := diDelta < 0;
    xStopped       := diDelta = 0;
END_IF;
END_PROGRAM
```

**Output:** `rPositionMm` holds the linear position in millimeters, calculated at 0.0125 mm per count with these constants. `rSpeedMmPerS` updates every 100 ms, and the three direction flags show forward, reverse, or standstill. The sampling period in the program is set by the timer, so the real period varies with the task cycle time. For precise speed measurement, use the module's built-in frequency or period measurement. The subtraction of the previous count remains correct across a 32-bit counter rollover when performed with two's-complement arithmetic in the same DINT type, though some PLC runtimes may flag arithmetic overflow, so verify the behavior on the target platform.

#### Example 2: Homing With Home Switch and Index Pulse

A state machine runs a homing sequence. The axis moves toward a home switch, stops its search on the switch, and then waits for the Z (index) latch to establish the zero reference.

```iecst
PROGRAM HomingSequence
VAR
    xStartHoming   AT %IX0.0 : BOOL;   // Start request
    xHomeSwitch    AT %IX0.1 : BOOL;   // Home sensor, TRUE when on the switch
    xIndexLatched  AT %IX0.2 : BOOL;   // Counter module flag: Z pulse captured after arming
    diCount        AT %ID0   : DINT;   // Current counter value

    xMoveToHome    AT %QX0.0 : BOOL;   // Drive command: slow move toward home
    xArmIndex      AT %QX0.1 : BOOL;   // Counter command: arm the index capture
    xResetCounter  AT %QX0.2 : BOOL;   // Counter command: set counter to zero

    iState         : INT := 0;
    rtStart        : R_TRIG;
    tonTimeout     : TON;
    xHomed         : BOOL;
    xHomingFault   : BOOL;
END_VAR

rtStart(CLK := xStartHoming);
tonTimeout(IN := (iState = 10 OR iState = 20), PT := T#30s);

CASE iState OF
    0: // Idle
        xMoveToHome   := FALSE;
        xArmIndex     := FALSE;
        xResetCounter := FALSE;
        IF rtStart.Q THEN
            xHomed       := FALSE;
            xHomingFault := FALSE;
            iState       := 10;
        END_IF;

    10: // Move toward the home switch
        xMoveToHome := TRUE;
        IF xHomeSwitch THEN
            xArmIndex := TRUE;       // Arm the Z latch once on the switch
            iState    := 20;
        END_IF;

    20: // Continue slowly until the index pulse is captured
        xMoveToHome := TRUE;
        IF xIndexLatched THEN
            xMoveToHome   := FALSE;
            xResetCounter := TRUE;   // Define the index position as zero
            iState        := 30;
        END_IF;

    30: // Finish
        xResetCounter := FALSE;
        xArmIndex     := FALSE;
        xHomed        := TRUE;
        iState        := 0;
END_CASE;

// Timeout protection
IF tonTimeout.Q THEN
    xMoveToHome  := FALSE;
    xArmIndex    := FALSE;
    xHomingFault := TRUE;
    iState       := 0;
END_IF;
END_PROGRAM
```

**Output:** the sequence moves toward the home switch, arms the index capture, and sets the counter to zero when the first Z pulse arrives after the switch. `xHomed` goes TRUE on completion, and `xHomingFault` goes TRUE if the sequence takes longer than 30 s. The names of the arm, latch, and reset signals correspond to typical counter-module features, but each PLC platform uses its own commands, so adapt them to the module in use. Real homing also needs a defined search direction, speed profile, limit handling, and a reverse-on-limit strategy.

#### Example 3: Reading an Absolute Encoder With Gray Decoding, Range Check, and Stuck-Value Detection

A raw position word from an SSI module is in Gray code. The program converts it to binary, scales it to degrees, and checks for out-of-range or frozen values.

```iecst
PROGRAM AbsoluteEncoder
VAR
    dwGrayRaw      AT %ID4 : DWORD;     // Raw 13-bit single-turn word from the SSI module (Gray coded)
    dwBinary       : DWORD;
    dwShifted      : DWORD;
    iBits          : INT := 13;
    rAngleDeg      : REAL;
    rAnglePrev     : REAL;

    tonStuck       : TON;
    xValueChanged  : BOOL;
    xEncoderFault  : BOOL;
    xRangeFault    : BOOL;
    dwMaxCode      : DWORD := 16#1FFF;  // 2^13 - 1
END_VAR

// Mask to the valid 13 bits
dwGrayRaw := dwGrayRaw AND dwMaxCode;

// Gray to binary: binary = gray XOR (gray >> 1) XOR (gray >> 2) XOR ...
dwBinary  := dwGrayRaw;
dwShifted := SHR(dwGrayRaw, 1);
WHILE dwShifted > 0 DO
    dwBinary  := dwBinary XOR dwShifted;
    dwShifted := SHR(dwShifted, 1);
END_WHILE;

// Range check (a valid word must not exceed the maximum code)
xRangeFault := dwBinary > dwMaxCode;

// Scale to degrees: 0 to 360 over 8192 steps
rAngleDeg := DWORD_TO_REAL(dwBinary) * 360.0 / 8192.0;

// Frozen-value detection: a rotating shaft changes value, and a stuck word indicates a fault when motion is expected
xValueChanged := rAngleDeg <> rAnglePrev;
rAnglePrev    := rAngleDeg;
tonStuck(IN := NOT xValueChanged, PT := T#5s);
xEncoderFault := tonStuck.Q OR xRangeFault;
END_PROGRAM
```

**Output:** `rAngleDeg` holds the shaft angle from 0° to just under 360°, with a step of about 0.044°. `xEncoderFault` is TRUE when the word is out of range or has not changed for 5 s. The frozen-value check is only meaningful while the shaft is expected to rotate, so gate it with a "motion commanded" condition in a real application, or the fault will trigger whenever the axis is stationary. Many SSI modules already return binary data or perform the Gray conversion internally, so check the module documentation before decoding. The conversion shown works for any word length up to 32 bits.

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| Position drifts or is lost over time (incremental) | Missed pulses from noise, input frequency too high, loose coupling, slipping shaft clamp | Check shielding and grounding, use a differential interface and a proper counter input, tighten the coupling or clamp |
| Count wrong by a few counts after each cycle | Z-pulse or counter reset timing, mechanical backlash | Use the index pulse for a repeatable reference, correct the backlash, verify the coupling |
| Counter counts in the wrong direction | A and B channels swapped, or the direction convention differs | Swap A and B (or A and /A with B and /B), or invert the direction in the module configuration |
| No counts | No supply, wrong supply voltage, open wire, output type mismatch, counter not enabled | Check supply and wiring, verify HTL or TTL compatibility, enable the counter and gate |
| Erratic or extra counts | Electrical noise, ground loop, shield unconnected, long unshielded cable | Use twisted-pair shielded cable, separate from power cables, fix grounding |
| Counts lost at high speed | Input filter or frequency limit too low | Use a hardware counter rated for the frequency, shorten the filter, and use differential signals |
| Absolute encoder reads a fixed value | Wiring fault, stuck code disc, clock not received, wrong interface setup | Check the clock and data wiring, verify the SSI timing and word length, inspect the encoder |
| Absolute value jumps at certain positions | Bad single-turn track, wrong Gray or binary decoding, wrong bit count | Verify the code type and word length in the module configuration, inspect the encoder |
| Multi-turn count wrong after power loss | Battery depleted (battery-buffered types), or the shaft moved while unpowered (no energy-harvesting) | Replace the battery, or re-home and re-set the offset. Verify the multi-turn type |
| Position error grows with speed | Coupling backlash, torsional flexibility, interpolation error, delay in data transfer | Use a stiffer coupling, check the update time, and compensate for the latency |
| Encoder overheats or bearings are noisy | Excess shaft loads, misalignment, rigid coupling, contamination | Realign, use a flexible coupling, check the loads, replace the encoder |
| Intermittent faults with vibration | Loose connector, cable fatigue, mounting resonance | Secure the cable and connector, use a flexible-rated cable, stiffen the mount |
| Damaged encoder after a shaft strike | Cracked disc or bent shaft | Replace the encoder, and prevent shaft impact during handling |

---

### Safety Considerations

- Standard encoders are **not** safety devices. Do not use a standard encoder as the only source of position or speed for a safety function such as safe speed monitoring or safe position.
- For **functional safety**, use encoders certified for the required level, with internal redundancy and diagnostics, evaluated by a **safe drive or safety controller**. Relevant standards include IEC 61800-5-2 for safe drive functions, ISO 13849-1 for Performance Levels, and IEC 61508 and IEC 62061 for SIL. Dual-encoder arrangements with cross-comparison are another approach.
- A **loss of the encoder signal** (cable break, supply loss, or a failed encoder) can cause a drive to run uncontrolled or an axis to overshoot. Provide encoder monitoring (wire-break detection by the differential receiver, frozen-value checks, and plausibility checks against the drive's own speed model) and define a safe reaction.
- Provide independent **hardware limit switches** and mechanical stops for axes where an overrun could injure people or damage the machine, because a faulty or lost encoder position cannot be relied on to stop motion.
- In **explosive atmospheres**, use encoders with the appropriate hazardous-area certification.
- Lock out and tag out machinery before mounting, aligning, or replacing encoders on rotating equipment, and guard exposed rotating shafts and couplings.

---

**Conclusion**

Rotary encoders convert shaft rotation into position, speed, and direction data that a PLC can use for control. Incremental encoders offer simple, fast, and low-cost pulse feedback that needs a reference for absolute position, while absolute encoders deliver a unique position at power-up through serial or fieldbus interfaces. Reliable use depends on matching resolution and output type to the PLC input, ensuring the counter can handle the maximum pulse frequency, using quadrature decoding correctly, coupling and mounting the encoder without mechanical stress, shielding and grounding the cable, homing and referencing correctly, and monitoring the signal for faults. Safety functions require certified encoder systems and independent protection.

### Related Topics

**Related Topics**

- Linear encoders and magnetostrictive position transducers
- High-speed counter inputs and interrupt-driven processing
- Motion control and servo drive feedback
- SSI, BiSS, and EnDat serial interfaces
- Resolvers and sin/cos signal interpolation
- Homing procedures and reference switches
- PROFINET, EtherNet/IP, and CANopen encoder profiles
- Inductive and magnetic proximity sensors as home switches
- Safe encoders and safety drive functions
- Sensor wiring practices, shielding, and EMC