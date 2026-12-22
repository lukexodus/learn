## Ultrasonic and Radar Sensors

### Introduction

**Ultrasonic sensors** and **radar sensors** measure distance, detect presence, and monitor level without touching the target. Both are **time-of-flight (ToF)** technologies: they emit energy, wait for the echo from a target, and convert the echo delay into a distance. Ultrasonic sensors use **sound waves** above the range of human hearing (typically 20 kHz to about 500 kHz in industrial devices). Radar sensors use **microwave electromagnetic waves** (commonly 6 GHz, 24 GHz, 61 GHz, 80 GHz, or higher bands in industrial devices).

In PLC systems, these sensors provide a discrete switching output, an analog output (4–20 mA or 0–10 V), or serial data (IO-Link, HART, Modbus RTU, or fieldbus) to report distance or level. Typical uses include tank and silo level, bulk-solid inventory, conveyor object detection, roll-diameter measurement, web-loop control, stacker height, vehicle and pallet detection, and liquid level through non-contact measurement.

**Key Points**

- Ultrasonic sensors are affected by **air temperature, air composition, turbulence, foam, and soft or angled targets**, but are insensitive to target color and transparency. They detect clear liquids and glass.
- Radar sensors are largely unaffected by **temperature, pressure, vapor, dust, and wind**, and some can measure through non-metallic tank roofs or windows. They depend on the target's **dielectric constant** and reflective geometry.
- Both technologies have a **blanking (dead) zone** near the face where measurement is unreliable.
- Output scaling, signal-loss behavior, and filtering must be configured and handled in the PLC program.
- Ranges, accuracies, and frequencies quoted here are typical values. Behavior varies by manufacturer and model, so consult the datasheet.

---

### Operating Principles

#### Time of Flight

The sensor emits a short burst, then measures the time $\Delta t$ until the echo returns. The one-way distance is half of the round-trip path:

$$d = \frac{v\,\Delta t}{2}$$

where $v$ is the propagation speed of the wave in the medium: the speed of sound for ultrasonic, and approximately the speed of light for radar.

#### Ultrasonic Propagation

An ultrasonic transducer (usually piezoelectric) vibrates at its resonant frequency to produce a sound pulse and then switches to listening mode to detect the echo. Because the same element often transmits and receives, a short **ringing period** after transmission sets the minimum measurable distance (the blanking zone).

The speed of sound in dry air depends on temperature:

$$v \approx 331.3\sqrt{1 + \frac{T}{273.15}}\ \text{m/s}$$

where $T$ is the air temperature in °C. A common linear approximation is:

$$v \approx 331.3 + 0.606\,T\ \text{m/s}$$

**Example: Temperature effect on measured distance**

An echo returns after $\Delta t = 11.66\ \text{ms}$.

- At $T = 20\ ^\circ\text{C}$: $v \approx 343.4\ \text{m/s}$, so $d = 343.4 \times 0.01166 / 2 \approx 2.00\ \text{m}$.
- If the true air temperature is $40\ ^\circ\text{C}$ but the sensor assumes $20\ ^\circ\text{C}$, the true speed is $v \approx 355.5\ \text{m/s}$, so the true distance is $355.5 \times 0.01166 / 2 \approx 2.07\ \text{m}$.

**Output:** an uncompensated sensor under-reads by about 3.4% in this case, roughly 70 mm at 2 m. Most industrial ultrasonic sensors include an internal temperature probe for compensation, though the probe measures air temperature **at the sensor**, so temperature gradients along the path (for example, hot air near a tank surface) can still cause error. Humidity, gas composition (such as CO₂ or ammonia vapor), and pressure also shift the speed of sound.

Sound attenuation in air increases with frequency, so lower-frequency sensors reach longer distances while higher-frequency sensors give finer resolution and narrower beams.

| Frequency (typical) | Typical range class | Characteristics |
| --- | --- | --- |
| 40 to 70 kHz | Several meters to 10 m or more | Long range, wide beam, large dead zone |
| 120 to 200 kHz | Up to roughly 1 to 3 m | Medium range, narrower beam |
| 300 to 500 kHz | Tens of mm to about 0.5 m | Short range, small dead zone, fine resolution |

#### Radar Propagation

Industrial radar sensors measure distance with one of two principles:

**1. Pulsed radar (pulse ToF).** The device emits very short microwave pulses and measures the echo delay using the equation above with $v \approx c$. Since $c$ is about $3 \times 10^8\ \text{m/s}$, delays are in the nanosecond range, so the electronics use equivalent-time sampling to resolve them.

**2. FMCW radar (frequency-modulated continuous wave).** The device transmits a continuous signal whose frequency sweeps linearly over a bandwidth $B$ during a sweep time $T_s$. The received echo is mixed with the transmitted signal, producing a **beat frequency** $f_b$ proportional to the distance:

$$f_b = \frac{2 d B}{c\,T_s} \quad\Rightarrow\quad d = \frac{c\,T_s\,f_b}{2B}$$

The range resolution depends on the sweep bandwidth:

$$\Delta d_{res} = \frac{c}{2B}$$

**Example: FMCW resolution**

- $B = 4\ \text{GHz}$ (typical of 80 GHz devices): $\Delta d_{res} = \dfrac{3 \times 10^8}{2 \times 4 \times 10^9} \approx 37.5\ \text{mm}$.
- $B = 250\ \text{MHz}$ (typical of narrower 24 GHz band use): $\Delta d_{res} = \dfrac{3 \times 10^8}{2 \times 2.5 \times 10^8} = 0.6\ \text{m}$.

**Output:** wider bandwidth separates closely spaced echoes better, which is why higher-frequency radar handles obstructions and tank internals more cleanly. Fine accuracy (millimeter level) is achieved by signal processing that interpolates the echo peak well beyond the raw resolution figure.

#### Beam Angle and Wavelength

The beam width of an antenna or transducer depends on its aperture $D$ relative to the wavelength $\lambda$:

$$\theta_{3dB} \approx 70^\circ \cdot \frac{\lambda}{D}$$

This approximation shows that, for a given size, a higher frequency (shorter wavelength) gives a narrower beam. Radar at 80 GHz ($\lambda \approx 3.75\ \text{mm}$) can form a beam of a few degrees with a compact antenna, while a 6 GHz device needs a much larger antenna for a similar beam.

---

### Comparison of Ultrasonic and Radar

| Criterion | Ultrasonic | Radar |
| --- | --- | --- |
| Wave type | Mechanical (sound) | Electromagnetic (microwave) |
| Propagation speed | ~343 m/s in air at 20 °C | ~$3 \times 10^8$ m/s |
| Temperature dependence | Strong (compensated in most sensors) | Negligible |
| Pressure and vacuum | Limited use, needs a medium to travel | Works in vacuum and high pressure (rated models) |
| Vapor, steam, foam, dust | Sensitive | Largely unaffected, foam can still absorb echo |
| Wind and turbulence | Can deflect or scatter the beam | Largely unaffected |
| Target dependence | Reflects well from nearly any hard surface, weak from soft or sound-absorbing material | Depends on dielectric constant and geometry, weak for low-$\varepsilon_r$ media |
| Transparent targets | Detected | Detected through plastic or glass windows, depends on target |
| Beam angle | Wide (typically 5° to 30°) | Narrower at high frequency (as little as 3° to 10°) |
| Typical range | ~0.02 m to roughly 10 m (up to 15 m or more for some) | ~0.05 m to 100 m or more |
| Typical accuracy | ~0.1% to 1% of range | ~1 mm to a few mm |
| Mounting through walls | Not through walls, needs open path | Through non-metallic walls, roofs, and windows (with limits) |
| Relative cost | Lower | Higher, though it has decreased with 80 GHz chips |
| Common uses | Short-range level, object detection, roll diameter, loop control | Process tanks, silos, harsh or high-temperature process, outdoor level |

---

### Sensor Construction and Output Types

#### Housing Styles

| Style | Notes |
| --- | --- |
| Cylindrical threaded (M12, M18, M30) | Common for ultrasonic proximity-style sensors, many with a right-angle or straight transducer face |
| Rectangular block | Larger transducers for longer range |
| Process-mounted (flanged, threaded G 3/4 to G 1½) | Used for level in tanks and silos |
| Horn or lens antenna (radar) | Directs the microwave beam and sets the beam angle |
| Plastic (PVDF, PP) or stainless steel | Chemical resistance and washdown ratings |

#### Output and Interface Options

| Output | Description |
| --- | --- |
| Discrete (PNP or NPN) | One or two switching points, set by teach-in |
| Window mode | Output is active only between two distances |
| Analog current (4–20 mA) | Proportional to distance, with the 4 mA offset making a broken wire (0 mA) detectable |
| Analog voltage (0–10 V) | Proportional to distance, more noise-sensitive over long cables |
| IO-Link | Digital distance value, parameterization, and diagnostics through the standard sensor connector |
| HART, Modbus RTU (RS-485), PROFIBUS PA, Foundation Fieldbus | Used in process instrumentation, mainly on level radars and ultrasonic level transmitters |
| 2-wire loop-powered (4–20 mA) | Power and signal on one pair, common for process level radar |

---

### Key Specifications and Terms

| Term | Meaning |
| --- | --- |
| **Sensing range** | The span between the minimum and maximum measurable distance |
| **Blanking zone (dead band)** | The region near the face where the sensor cannot measure, caused by transducer ringing (ultrasonic) or minimum-range electronics (radar) |
| **Beam angle** | The cone angle (usually the −3 dB width) within which echoes are received |
| **Resolution** | The smallest distance change the sensor can report |
| **Accuracy** | The deviation from the true value, often stated as a percentage of the measured distance or full scale, or in mm |
| **Repeatability** | Variation of repeated measurements under identical conditions |
| **Hysteresis** | Difference between switch-on and switch-off distance, preventing output chatter |
| **Response time and update rate** | How often a new measurement is available, often tens to hundreds of ms for ultrasonic, and 10 ms to about 1 s for process radar |
| **Sync and multiplex** | Inputs or protocols that coordinate several sensors to avoid acoustic or RF crosstalk |

The **update rate** limits how quickly an object can be tracked. For an ultrasonic sensor, the maximum measurement rate is bounded by the echo return time. At range $d_{max}$, the pulse cycle must be at least:

$$T_{cycle,min} \approx \frac{2 d_{max}}{v}$$

**Example:** for $d_{max} = 5\ \text{m}$ and $v = 343\ \text{m/s}$, $T_{cycle,min} \approx 29\ \text{ms}$, so the sensor cannot update faster than about 34 Hz at that range, and real devices add processing time.

---

### Beam Geometry and Installation

#### Footprint and Clearance

The beam widens with distance. For a half-angle $\alpha = \theta/2$, the spot diameter at distance $d$ is:

$$D_{spot} \approx 2\,d\,\tan\alpha$$

**Example:** a sensor with a 12° total beam angle, at 3 m:

$$D_{spot} \approx 2 \times 3 \times \tan(6^\circ) \approx 0.63\ \text{m}$$

**Output:** the beam covers a circle roughly 0.63 m across, so walls, pipes, ladders, and agitator blades inside that cone can generate false echoes. Keep the cone clear of obstructions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="13">
<text x="360" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Beam Cone, Blanking Zone, and Tank Mounting (svg_diagram)</text>
<rect x="90" y="50" width="120" height="26" rx="4" fill="none" stroke="#888" stroke-width="2" />
<text x="150" y="68" text-anchor="middle" fill="currentColor">Sensor</text>
<line x1="150" y1="76" x2="60" y2="290" stroke="#888" stroke-width="2" />
<line x1="150" y1="76" x2="240" y2="290" stroke="#888" stroke-width="2" />
<line x1="40" y1="290" x2="260" y2="290" stroke="#888" stroke-width="3" />
<text x="150" y="314" text-anchor="middle" fill="currentColor">Target surface</text>
<line x1="150" y1="76" x2="150" y2="288" stroke="#888" stroke-width="1" stroke-dasharray="5,4" marker-end="url(#ua)" />
<line x1="150" y1="76" x2="150" y2="116" stroke="#888" stroke-width="6" />
<text x="160" y="100" fill="currentColor">Blanking zone</text>
<text x="160" y="230" fill="currentColor">Measured distance</text>
<rect x="400" y="60" width="260" height="250" fill="none" stroke="#888" stroke-width="2" />
<text x="530" y="52" text-anchor="middle" fill="currentColor">Tank</text>
<rect x="490" y="62" width="80" height="22" rx="4" fill="none" stroke="#888" stroke-width="2" />
<text x="530" y="78" text-anchor="middle" fill="currentColor">Sensor</text>
<line x1="530" y1="84" x2="480" y2="220" stroke="#888" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="530" y1="84" x2="580" y2="220" stroke="#888" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="402" y1="220" x2="658" y2="220" stroke="#888" stroke-width="2" />
<text x="530" y="244" text-anchor="middle" fill="currentColor">Product surface</text>
<rect x="408" y="130" width="14" height="150" fill="none" stroke="#888" stroke-width="2" />
<text x="415" y="300" text-anchor="middle" fill="currentColor">Obstruction (avoid)</text>
</svg>

#### Installation Guidelines

| Topic | Guidance |
| --- | --- |
| Perpendicularity | Aim the sensor face squarely at the target. Tilting away from perpendicular by more than a few degrees (often 3° to 5° for flat surfaces) can reflect the echo away from the receiver |
| Minimum distance | Keep the target outside the blanking zone at all times |
| Clearance from walls | Keep the beam cone clear of tank walls and internals. Mount away from the wall by a distance given in the datasheet (often at least a few tenths of a meter for process tanks) |
| Nozzles and stilling pipes | Keep nozzles short and wide relative to the beam, with a smooth inside. Use the manufacturer's nozzle limits to prevent ringing and multipath |
| Fill streams | Do not mount over the filling stream, which generates false echoes and turbulence |
| Sound-absorbing targets | Foam, wool, loose powders, and granules reflect ultrasonic poorly. Consider radar, a different mounting angle, or a different technology |
| Angled bulk-solid surfaces | Sloped or conical product surfaces deflect the echo. Aim at the point where the signal is strongest, and adjust the sensor angle if the device supports it |
| Sensor-to-sensor spacing | Adjacent ultrasonic sensors can hear each other. Use the sync or multiplex function, or keep the separation specified in the datasheet |
| Temperature and sun | Shield the transducer from direct sun and extreme radiant heat, which can create thermal gradients across the beam path |
| Condensation and buildup | Deposits on the transducer or radar window alter the signal. Use self-cleaning or heated variants, or schedule cleaning |
| Cabling | Use shielded cable for analog and long runs, and separate from VFD and motor power cables |
| Radar windows | Radar can measure through plastic roofs and windows (such as PP or PTFE), but metal blocks it. Check wall thickness and material against the manufacturer's limits |

---

### Radar Level Measurement Considerations

#### Dielectric Constant and Reflection

The fraction of microwave power reflected from a surface depends on the relative permittivity $\varepsilon_r$ of the medium. For a normal-incidence interface from air ($\varepsilon_r \approx 1$), the power reflection coefficient is:

$$R = \left(\frac{\sqrt{\varepsilon_r} - 1}{\sqrt{\varepsilon_r} + 1}\right)^2$$

| Medium | Typical $\varepsilon_r$ | Approx. reflection $R$ |
| --- | --- | --- |
| Hydrocarbon (oil, fuel) | ~2 | ~3% |
| Dry powders, granules | ~1.5 to 3 | ~1% to ~7% |
| Alcohols | ~15 to 25 | ~45% to ~55% |
| Water | ~80 | ~64% |
| Conductive metal surface | Very high | ~100% |

Values vary with temperature, moisture content, and composition. Low-$\varepsilon_r$ media return a weak echo, so choose a higher-frequency radar with a focused beam, a larger antenna, or a guided-wave radar with a probe for low-reflectivity products.

#### Radar Types for Process Level

| Type | Principle | Typical use |
| --- | --- | --- |
| Non-contact radar (pulse or FMCW), 6 to 26 GHz | Free-space beam from the top of the tank | General tank and silo level |
| Non-contact radar, 60 to 80 GHz | Narrow beam, high resolution, small antenna | Narrow nozzles, tank internals, solids with low reflectivity, small vessels |
| Guided-wave radar (GWR, TDR) | Pulse travels along a rod or cable, reflected at the product surface | Low-$\varepsilon_r$ liquids, foam, small tanks, interface measurement |
| Radar proximity or presence sensors | Short-range sensing in a compact housing | Object, vehicle, and motion detection |
| Doppler motion detectors | Detect movement through the frequency shift of the echo | Door and gate openers, simple motion switches |

For Doppler sensors, the frequency shift from a target moving radially at speed $v_t$ is:

$$f_D = \frac{2\,v_t\,f_0}{c}$$

**Example:** a 24 GHz Doppler sensor and a target approaching at 1 m/s:

$$f_D = \frac{2 \times 1 \times 24 \times 10^9}{3 \times 10^8} = 160\ \text{Hz}$$

**Output:** a frequency shift of about 160 Hz indicates motion at 1 m/s. Doppler sensors detect movement but do not report static presence or absolute distance.

---

### Teaching, Scaling, and Configuration

#### Teach-In

Many ultrasonic sensors learn the switching distances by **teach-in**: with the target at the desired near position, the user triggers the teach input (a button, a wire connected to +V or 0 V, or an IO-Link command), then repeats at the far position. The sensor stores the points as the analog output limits or the switching points.

#### Switching Modes

| Mode | Behavior |
| --- | --- |
| Single switching point | Output changes at one distance, with hysteresis |
| Window | Output active inside a band between two distances |
| Two-point (hysteresis) | Output turns on at one distance and off at another (for example, pump on/off) |
| Object detection with background | Detects an object between sensor and a fixed background |
| Analog output mode | Distance mapped to 4–20 mA or 0–10 V over a taught span |

#### Scaling an Analog Output to Engineering Units

Let the sensor map distance linearly from $d_{near}$ (at $I_{min}$) to $d_{far}$ (at $I_{max}$). With a 4–20 mA output:

$$d = d_{near} + \frac{I - 4}{16}\,(d_{far} - d_{near})$$

For a level application where the sensor looks down, level is the tank height minus the measured distance:

$$L = H - d$$

**Example:** a tank is 4.00 m tall. The sensor is taught with 4 mA at 0.30 m (full) and 20 mA at 3.80 m (empty). The PLC reads 12 mA.

$$d = 0.30 + \frac{12 - 4}{16}(3.80 - 0.30) = 0.30 + 0.5 \times 3.50 = 2.05\ \text{m}$$



$$L = 4.00 - 2.05 = 1.95\ \text{m}$$

**Output:** the product level is 1.95 m. Convert to volume with the tank's geometry (for a vertical cylinder, $V = \pi r^2 L$).

#### Raw Count Scaling in the PLC

For an analog input module that returns an integer count between $N_{min}$ and $N_{max}$ for 4–20 mA, the generic linear scaling is:

$$EU = EU_{min} + \frac{N - N_{min}}{N_{max} - N_{min}}\,(EU_{max} - EU_{min})$$

The count range is module-specific (for example, 0 to 27648 for many Siemens modules, 6400 to 32000 for some 4–20 mA configurations, or 0 to 65535 for others), so use the figures from the input module datasheet.

---

### Signal Quality, Filtering, and Loss of Echo

#### Common Sources of Error

| Cause | Effect | Mitigation |
| --- | --- | --- |
| Temperature gradient (ultrasonic) | Distance error | Use sensor compensation, shield from sun, add an external temperature input if supported |
| Air currents, wind, and turbulence (ultrasonic) | Fluctuating or lost echo | Use a stilling tube, increase averaging, move the sensor |
| Foam and surface ripples | Weak or erratic echo | Use radar or guided-wave radar, add filtering |
| Multipath and false echoes | Ghost readings from tank internals | Use the sensor's echo-map or false-echo suppression function |
| Dust and condensation on the face | Reduced sensitivity | Clean, use heated or self-cleaning variants |
| Soft or angled targets | Weak or deflected echo | Change technology or mounting angle |
| Electrical noise | Jitter on the analog line | Use shielded twisted-pair cable, 4–20 mA instead of voltage, and proper grounding |

#### Loss-of-Echo Handling

When no valid echo is received, sensors respond according to their configuration, commonly one of:

- Hold the last valid value for a set time.
- Drive the analog output to a fault level (for example, 3.6 mA or 21 mA, in line with NAMUR NE43 conventions, where the sensor supports it).
- Drive the discrete output to a defined safe state.

The PLC program must interpret these fault values, not treat them as valid measurements. Treat any reading outside the 4–20 mA valid span (for example, below about 3.8 mA or above about 20.5 mA) as a fault. Exact thresholds depend on the device, so check its manual.

---

### PLC Interface and Programming

#### Wiring Considerations

- Match **PNP or NPN** output polarity to the PLC input type (PNP pairs with a sinking input, NPN with a sourcing input).
- Wire **4–20 mA** devices to a current-input analog module. Loop-powered 2-wire devices need a loop power supply, so check that the supply voltage minus the drops across the loop (module input resistance and cable) leaves enough compliance voltage at the sensor.
- Use **shielded** cable for analog signals, and ground the shield at one end (typically at the PLC or panel) unless the manufacturer specifies otherwise.
- Common cable colors for DC sensors: brown (+V), blue (0 V), black (output), white (second output or teach input). Always verify against the datasheet.

#### Example 1: Scaling an Analog Level Signal with Fault Detection (Structured Text)

```iecst
PROGRAM LevelScaling
VAR
    iRawCount      AT %IW0 : INT;       // Raw analog input count, 4-20 mA
    rTankHeight    : REAL := 4.00;      // m, sensor reference to tank bottom
    rDistNear      : REAL := 0.30;      // m, distance at 20 mA... see scaling below
    rDistFar       : REAL := 3.80;      // m, distance at the far span end
    iCountMin      : INT  := 6400;      // Count at 4 mA (module dependent)
    iCountMax      : INT  := 32000;     // Count at 20 mA (module dependent)
    iFaultLow      : INT  := 5920;      // Count slightly below 4 mA (about 3.7 mA)
    iFaultHigh     : INT  := 32640;     // Count slightly above 20 mA (about 20.4 mA)

    rDistance      : REAL;
    rLevel         : REAL;
    xSignalFault   : BOOL;
END_VAR

// Fault detection: a reading outside the valid span means wire break or sensor fault
xSignalFault := (iRawCount < iFaultLow) OR (iRawCount > iFaultHigh);

IF NOT xSignalFault THEN
    // Linear scaling: iCountMin maps to rDistNear, iCountMax maps to rDistFar
    rDistance := rDistNear + (INT_TO_REAL(iRawCount - iCountMin)
                 / INT_TO_REAL(iCountMax - iCountMin)) * (rDistFar - rDistNear);

    // Level is tank height minus the measured distance
    rLevel := rTankHeight - rDistance;
END_IF;
END_PROGRAM
```

**Output:** `rLevel` holds the product level in meters, and `xSignalFault` becomes TRUE when the signal leaves the valid span (a broken loop reads near 0 mA). The count values depend on the analog module, so replace the example constants with the module's documented figures. When a fault is active, the program leaves `rLevel` at its last value, so downstream logic must check `xSignalFault` before using the level.

#### Example 2: Filtered Level With Pump Control and Hysteresis

A moving-average filter smooths ripples before the level feeds a pump hysteresis control.

```iecst
PROGRAM PumpLevelControl
VAR_INPUT
    rLevel        : REAL;      // m, scaled level from the scaling block
    xSignalFault  : BOOL;
END_VAR
VAR
    rLevelOn      : REAL := 1.20;    // Start pump above this level
    rLevelOff     : REAL := 0.40;    // Stop pump below this level
    aSamples      : ARRAY[0..9] OF REAL;
    iIndex        : INT := 0;
    iLoop         : INT;
    rSum          : REAL;
    rFiltered     : REAL;
    xPumpCmd      AT %QX0.0 : BOOL;
END_VAR

// Circular buffer moving average over 10 samples
aSamples[iIndex] := rLevel;
iIndex := (iIndex + 1) MOD 10;

rSum := 0.0;
FOR iLoop := 0 TO 9 DO
    rSum := rSum + aSamples[iLoop];
END_FOR;
rFiltered := rSum / 10.0;

// Hysteresis control with fail-safe stop on fault
IF xSignalFault THEN
    xPumpCmd := FALSE;
ELSIF rFiltered >= rLevelOn THEN
    xPumpCmd := TRUE;
ELSIF rFiltered <= rLevelOff THEN
    xPumpCmd := FALSE;
END_IF;
END_PROGRAM
```

**Output:** the pump starts when the filtered level exceeds 1.20 m, stops below 0.40 m, and holds its state in between, which prevents rapid cycling. A signal fault forces the pump off. Note that the buffer needs about 10 scans to fill after startup, so the first few filtered values are biased, and the sample period (the task cycle time) sets the filter's time constant. Whether a pump should stop or continue on a sensor fault is a process decision, so choose the safe state for the actual plant.

#### Example 3: Object Detection With Window and Debounce

An ultrasonic proximity sensor in window mode signals a pallet present between 0.5 m and 1.5 m. A debounce timer filters flicker.

```iecst
PROGRAM PalletDetect
VAR
    xWindowOut    AT %IX0.0 : BOOL;   // PNP output, TRUE when the target is inside the taught window
    tonPresent    : TON;
    tofHold       : TOF;
    xPalletReady  : BOOL;
END_VAR

// Require 300 ms of stable detection before accepting a pallet
tonPresent(IN := xWindowOut, PT := T#300ms);

// Hold the signal for 200 ms through brief dropouts
tofHold(IN := tonPresent.Q, PT := T#200ms);
xPalletReady := tofHold.Q;
END_PROGRAM
```

**Output:** `xPalletReady` goes TRUE after 300 ms of continuous detection and ignores dropouts shorter than 200 ms. Pick timer values from the sensor update rate and the process speed, because a sensor that updates every 50 ms cannot be debounced with a time shorter than a few update cycles.

---

### Selection

```mermaid
flowchart TD
    A["Define target, range, environment, accuracy"] --> B{"Harsh process conditions: vapor, steam, dust, pressure, high temperature?"}
    B -- "Yes" --> C{"Low dielectric constant or foam?"}
    C -- "Yes" --> D["Guided-wave radar or 60 to 80 GHz radar"]
    C -- "No" --> E["Non-contact radar"]
    B -- "No" --> F{"Target sound-absorbing, very dusty, or strongly turbulent?"}
    F -- "Yes" --> E
    F -- "No" --> G{"Range under about 10 m and moderate accuracy acceptable?"}
    G -- "Yes" --> H["Ultrasonic sensor"]
    G -- "No" --> E
    D --> I["Check beam angle, blanking zone, mounting and nozzle limits"]
    E --> I
    H --> I
    I --> J["Choose output: discrete, 4-20 mA, IO-Link or fieldbus"]
    J --> K["Verify temperature, rating, hazardous-area approval and PLC interface"]
```

#### Selection Checklist

| Factor | Question |
| --- | --- |
| Target | Material, surface (hard, soft, foamy, powdery), angle, size, dielectric constant |
| Range | Minimum and maximum distance, and the blanking zone |
| Accuracy | Required resolution and the effect of temperature compensation |
| Environment | Temperature, pressure, vapor, dust, wind, condensation, washdown |
| Obstructions | Tank internals, agitators, nozzles, fill streams |
| Update rate | How fast the target or level changes |
| Output | Discrete, analog, IO-Link, or fieldbus, and loop power |
| Approvals | Hazardous-area ratings, hygienic, or radio-regulatory approval for the region |

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| No echo or fault output | Target inside the blanking zone or beyond range, misaligned, soft target | Check distance limits, aim perpendicular, change mode or technology |
| Reading jumps or jitters | Turbulence, foam, ripples, electrical noise, ghost echoes | Increase filtering or damping, use a stilling tube, run echo mapping, improve shielding |
| Reading drifts with the day | Temperature gradients, sun heating | Shield the sensor, use compensation, relocate |
| Always reads a fixed short distance | Obstruction or nozzle ringing in the beam | Clear the cone, shorten the nozzle, run false-echo suppression |
| Wrong level at high temperature or vapor | Speed of sound change (ultrasonic) | Switch to radar, or add compensation |
| Weak signal with radar | Low-$\varepsilon_r$ product, buildup on the antenna, wrong antenna size | Use higher frequency, larger antenna, or guided-wave radar; clean |
| Two sensors interfere | Acoustic or RF crosstalk | Use sync or multiplex, increase spacing, or stagger the aim |
| Analog value at 0 mA | Wire break, no power, loop power insufficient | Check wiring, supply voltage, and loop resistance |
| Reading lower than actual at fixed offset | Wrong teach points or offset | Re-teach, and recheck the reference datum |
| Switching output chatters | Target at the threshold, too little hysteresis | Increase hysteresis or add debounce in the PLC |

---

### Safety and Regulatory Considerations

- Standard ultrasonic and radar sensors are **not** safety devices. Do not use them as the sole protection for personnel or machine guarding. Use safety-rated devices (for example, safety laser scanners or safety radar certified to the applicable standard) wired to a safety relay or safety PLC.
- **Overfill protection** can be a safety function. If the sensor is part of such a function, use an instrument with the appropriate certification (for example, IEC 61508 and IEC 61511 for process safety, with a defined SIL), and do not rely on a basic measurement sensor.
- In **hazardous (explosive) areas**, use instruments approved for the zone and gas or dust group, with the proper barriers or intrinsic-safety circuits, and follow the applicable codes.
- Radar devices operate under **radio regulations** that vary by region (for example, frequency band, power, and tank-versus-open-air use). Use only models approved for the installation country.
- Ultrasonic sensors in the audible range or at high sound pressure levels can disturb nearby people or animals, so check the datasheet for the sound level at the installation point.
- Lock out and tag out equipment before servicing sensors on tanks, silos, or moving machinery. Treat vessel entry as a confined-space activity.

---

**Conclusion**

Ultrasonic and radar sensors provide non-contact distance, presence, and level measurement through time-of-flight. Ultrasonic sensors are cost-effective and indifferent to target color and transparency, but depend on air conditions and have difficulty with foam, soft materials, and turbulence. Radar sensors withstand harsh process environments, measure over longer ranges with high accuracy, and can work through non-metallic walls, but depend on the target's dielectric properties and typically cost more. Reliable PLC integration depends on choosing the right technology for the medium and environment, respecting the blanking zone and beam geometry, scaling analog signals correctly, detecting loss of echo and signal faults, and filtering the measurement in the program.

### Related Topics

**Related Topics**

- Photoelectric and laser distance sensors
- Inductive and capacitive proximity sensors
- Guided-wave radar and hydrostatic level transmitters
- Analog input modules, scaling, and 4–20 mA loop design
- IO-Link sensor integration and parameterization
- HART, Modbus RTU, and PROFIBUS PA for process instruments
- Hazardous-area instrumentation and intrinsic safety
- Safety radar, safety laser scanners, and light curtains
- Filtering, averaging, and PID control of level loops
- Sensor wiring practices, shielding, and EMC