## Level Measurement Technologies


### Overview

Level measurement determines the height, and by extension the volume or mass, of a liquid, slurry, granular solid, or powder inside a vessel, tank, silo, sump, or open channel. In a PLC-based system, level sensors are some of the most common field inputs. They feed inventory tracking, pump and valve sequencing, batching, overfill protection, and dry-run protection.

Level instruments fall into two functional families:

- **Point (discrete) level devices** report whether the material has reached a specific height. The PLC reads a discrete (ON/OFF) signal.
- **Continuous level devices** report the material height across the full measuring range. The PLC reads an analog (typically 4–20 mA) or digital fieldbus signal.

No single technology suits every application. Selection depends on the medium (liquid, slurry, powder), its dielectric constant, density, conductivity, temperature, pressure, foaming, vapors, agitation, vessel geometry, hazardous-area classification, accuracy, and cost.

**Key Points**

- Point sensors are best for alarms, interlocks, and simple ON/OFF control.
- Continuous sensors enable inventory calculation, PID control, trending, and analytics.
- Contact technologies touch the process. Non-contact technologies measure from above or outside the vessel.
- The PLC program is responsible for scaling, filtering, diagnostics, alarm logic, and fail-safe behavior, in addition to reading the signal.

### Classification of Level Measurement Technologies

| Category | Technologies |
| --- | --- |
| Point, contact | Float switch, conductive probe, capacitance switch, vibrating fork, rotary paddle, thermal dispersion switch, diaphragm switch |
| Point, non-contact | Optical (prism) switch, ultrasonic gap switch, external capacitive switch (non-invasive) |
| Continuous, contact | Hydrostatic pressure, differential pressure (DP), bubbler, guided wave radar (GWR), capacitance/RF admittance probe, magnetostrictive, float-and-tape, servo displacer, magnetic level gauge with transmitter |
| Continuous, non-contact | Ultrasonic, free-space (non-contact) radar, laser, radiometric (gamma) |
| Indirect | Load cells (weight-based), flow integration |

### Fundamental Terminology

- **Lower Range Value (LRV) / Upper Range Value (URV)**: the process values assigned to 4 mA and 20 mA.
- **Span**: $URV - LRV$.
- **Blocking distance (dead zone)**: the region near a top-mounted non-contact sensor where echoes cannot be reliably measured.
- **Dielectric constant ($\varepsilon_r$)**: a material property that strongly affects radar and capacitance devices. Water is about 80, many hydrocarbons are about 2–4, and air is about 1.
- **Specific gravity / density ($\rho$)**: needed for hydrostatic and DP measurement.
- **Dead band / hysteresis**: the separation between ON and OFF thresholds, used to prevent chattering.
- **Repeatability vs. accuracy**: repeatability is the consistency of repeated readings. Accuracy is the closeness to the true value.
- **Fail-safe state**: the output state the device assumes on power loss or fault (for example, a high-level switch that de-energizes on alarm).

### Illustration: Common Sensor Placement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" role="img" aria-labelledby="t1">
<title id="t1">Common Level Sensor Placement (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Common Level Sensor Placement (svg_diagram)</text>

<rect x="250" y="70" width="200" height="300" fill="none" stroke="currentColor" stroke-width="3" />

<rect x="252" y="220" width="196" height="148" fill="currentColor" fill-opacity="0.15" />
<line x1="252" y1="220" x2="448" y2="220" stroke="currentColor" stroke-width="2" stroke-dasharray="6 3" />
<text x="352" y="245" text-anchor="middle" font-size="12" fill="currentColor">Liquid</text>

<rect x="320" y="50" width="40" height="20" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="340" y1="70" x2="310" y2="220" stroke="currentColor" stroke-dasharray="4 4" />
<line x1="340" y1="70" x2="370" y2="220" stroke="currentColor" stroke-dasharray="4 4" />
<text x="340" y="44" text-anchor="middle" font-size="12" fill="currentColor">Non-contact radar / ultrasonic</text>

<rect x="400" y="52" width="30" height="18" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="415" y1="70" x2="415" y2="350" stroke="currentColor" stroke-width="3" />
<text x="520" y="62" font-size="12" fill="currentColor">Guided wave radar probe</text>
<line x1="515" y1="58" x2="432" y2="60" stroke="currentColor" />

<rect x="450" y="120" width="40" height="16" fill="none" stroke="currentColor" stroke-width="2" />
<text x="498" y="132" font-size="12" fill="currentColor">High-level float switch</text>

<rect x="210" y="320" width="40" height="16" fill="none" stroke="currentColor" stroke-width="2" />
<text x="206" y="318" text-anchor="end" font-size="12" fill="currentColor">Low-level vibrating fork</text>

<line x1="250" y1="355" x2="200" y2="355" stroke="currentColor" stroke-width="2" />
<rect x="150" y="343" width="50" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="175" y="392" text-anchor="middle" font-size="12" fill="currentColor">Hydrostatic / DP transmitter</text>

<line x1="470" y1="220" x2="470" y2="370" stroke="currentColor" stroke-width="1.5" />
<text x="478" y="300" font-size="12" fill="currentColor">h (level)</text>

<line x1="230" y1="370" x2="470" y2="370" stroke="currentColor" stroke-width="3" />
</svg>

### Point Level Technologies

#### Float Switches

A buoyant float follows the liquid surface and actuates a magnetic reed switch or mechanical contact at a set height.

- **Output**: dry contact (NO/NC), sometimes with a change-over contact.
- **Strengths**: simple, inexpensive, no power needed at the sensor for reed types, and easy to wire to PLC digital inputs.
- **Limitations**: moving parts can stick with sticky, coating, or crystallizing media. Density must be sufficient to float the device. Foam and turbulence cause false triggers. Mechanical wear limits life.
- **Typical uses**: sump pumps, clean-water tanks, backup alarms.

#### Conductive (Conductivity) Probes

Electrodes of different lengths detect the presence of a conductive liquid by completing a low-voltage AC circuit through the liquid, usually via a dedicated level relay. AC excitation reduces electrolysis and electrode corrosion.

- **Strengths**: no moving parts, and multiple points can be set with one probe set.
- **Limitations**: only for conductive liquids (water-based). Not suitable for oils, solvents, or deionized water. Fouling can cause false readings.

#### Capacitance Point Switches

A probe and the vessel wall (or a second electrode) act as a capacitor. When the material covers the probe, the capacitance increases because the dielectric constant of the material is higher than that of air.

- **Strengths**: works with liquids and many solids, and has no moving parts.
- **Limitations**: buildup on the probe can cause false indication unless the device has active-shield or buildup-compensation circuitry. It requires calibration for the medium.

#### Vibrating Fork (Tuning Fork) Switches

A piezoelectric drive makes a fork vibrate at its natural frequency. When the fork is immersed, the frequency and amplitude change, and the electronics detect the change.

- **Strengths**: largely insensitive to density, conductivity, dielectric constant, and flow. Suitable for many liquids and slurries. Self-monitoring versions are available.
- **Limitations**: very viscous or heavily coating media can dampen the fork. Some solids applications need specially designed forks.
- **Output**: relay, transistor (PNP/NPN), or two-wire current-step (for example, 8/16 mA) signals.

#### Rotary Paddle Switches

A slow-speed motor turns a paddle. When material covers the paddle and stops its rotation, a switch actuates. Common for bulk solids in silos and hoppers.

- **Limitations**: mechanical wear, and the paddle shaft must be kept clear of buildup.

#### Optical (Prism) Switches

An infrared LED and photodetector are coupled through a prism. Total internal reflection occurs when the tip is in air, and light is lost when the tip is immersed in liquid.

- **Strengths**: compact and fast, with a small switching hysteresis.
- **Limitations**: coating of the prism, and opaque or highly scattering media.

#### Thermal Dispersion Switches

A heated element and a reference temperature element detect the cooling effect of a liquid or flowing medium. The difference in temperature indicates wet or dry conditions.

- **Strengths**: can also detect flow.
- **Limitations**: slower response, and influenced by process temperature.

#### Ultrasonic Gap Switches

Two piezoelectric crystals face each other across a gap. When liquid fills the gap, ultrasonic energy transmits between them. This is common for non-intrusive detection and in pipes or sight-tube applications.

### Continuous Level Technologies

#### Hydrostatic Pressure Transmitters

A submersible or tank-bottom-mounted pressure sensor measures the pressure of the liquid column. The level is inferred from the pressure.

$$h = \frac{P}{\rho g}$$

where $h$ is the level (m), $P$ the gauge pressure (Pa), $\rho$ the liquid density (kg/m³), and $g = 9.80665$ m/s².

- **Strengths**: simple, robust, independent of foam, vapors, and tank internals.
- **Limitations**: accuracy depends on knowing the density, and density changes with temperature and composition cause error. In closed pressurized tanks, a differential measurement is needed.

#### Differential Pressure (DP) Level Transmitters

In a closed or pressurized tank, the high-pressure side connects to the bottom of the tank and the low-pressure side to the vapor space (dry leg) or to a liquid-filled reference column (wet leg).

For a **dry leg** (vapor space with negligible head):

$$\Delta P = \rho g h$$

For a **wet leg** of height $H$ filled with fluid of density $\rho_{leg}$:

$$\Delta P = \rho g h - \rho_{leg} g H$$

At empty ($h = 0$), the wet leg gives a negative differential pressure, so the transmitter is configured with **zero elevation**. If the transmitter is mounted below the lower tap, **zero suppression** is applied instead.

- **Strengths**: well proven, available with remote diaphragm seals for corrosive, viscous, or hot media.
- **Limitations**: impulse lines can plug or freeze. Wet legs may evaporate or have density changes. Density changes of the process affect accuracy.

#### Bubbler (Purge) Systems

A dip tube is submerged in the liquid, and a small, constant flow of air or inert gas is supplied. The back-pressure needed to push bubbles out of the tube equals the hydrostatic head: $P_{air} = \rho g h$.

- **Strengths**: the sensor electronics stay away from the process, and the method suits corrosive or dirty fluids and open tanks.
- **Limitations**: it needs a gas supply, and the tube outlet can clog.

#### Ultrasonic (Non-Contact) Transmitters

The transducer emits an acoustic pulse and measures the time of flight $t$ of the echo from the surface. The distance is:

$$d = \frac{c\,t}{2}$$

The speed of sound in air depends on temperature, so the device includes a temperature sensor for compensation. A common approximation is:

$$c \approx 331.3 + 0.606\,T$$

where $T$ is in °C and $c$ is in m/s. The level is then $h = H_{tank} - d$, where $H_{tank}$ is the distance from the sensor face to the tank bottom (the reference point).

- **Strengths**: non-contact, no moving parts, moderate cost, and suited to water, wastewater, and many chemicals.
- **Limitations**: affected by foam, heavy vapors, dust, steam, temperature gradients, condensation on the transducer, strong turbulence, and obstructions in the beam. It has a blocking distance and a limited pressure rating, and it needs air or gas as a medium (not for vacuum).

#### Non-Contact Radar (Pulse and FMCW)

A microwave antenna emits electromagnetic waves, and the reflection from the medium surface is analyzed.

**Pulse radar** measures the time of flight directly, with $d = c t/2$. With $c \approx 3 \times 10^8$ m/s, a 10 m distance corresponds to a round trip of about 66.7 ns.

**FMCW (Frequency Modulated Continuous Wave) radar** sweeps a frequency range $B$ over a sweep time $T_s$. The beat frequency $f_b$ between the transmitted and the received signal is proportional to distance:

$$f_b = \frac{2d}{c}\cdot\frac{B}{T_s} \quad\Rightarrow\quad d = \frac{c\,f_b\,T_s}{2B}$$

- **Strengths**: largely unaffected by temperature, pressure, vapors, and dust (the effect varies by frequency), and it works in vacuum. It offers high accuracy (millimeter-range on many modern devices) and is available in 6 GHz, 26 GHz, and 80 GHz bands (typical, vendor-dependent). Higher frequencies give narrower beams and perform better with small nozzles, solids, and obstructed tanks.
- **Limitations**: low-dielectric media (for example, some hydrocarbons) give weak reflection, so the transmitter selection must be matched to the medium. Heavy foam and condensation on the antenna can degrade performance. It requires echo-curve tuning to mask false echoes from agitators, ladders, and welds.

#### Guided Wave Radar (GWR)

Low-energy microwave pulses travel along a rod, cable, or coaxial probe. A reflection occurs where the dielectric constant changes (the product surface), and the time of flight gives the level, as in time-domain reflectometry (TDR).

- **Strengths**: little effect from vapors, foam (within limits), density, pressure, and temperature changes. It suits narrow vessels, bypass chambers, and interface measurement (for example, oil over water).
- **Limitations**: the probe contacts the product, which can cause buildup or coating problems. Very low-dielectric media give weak signals. Long flexible cables can sway in turbulent or windy conditions.

#### Capacitance / RF Admittance Probes

A rod or cable probe and the tank wall (or a reference electrode) form a capacitor. As the level rises, the effective dielectric between the electrodes increases, and the capacitance rises approximately linearly with the covered length $h$:

$$C(h) \approx C_0 + k\,(\varepsilon_r - 1)\,h$$

where $C_0$ is the capacitance in air and $k$ is a probe-geometry constant per unit length. For a coaxial probe, $k = \dfrac{2\pi\varepsilon_0}{\ln(r_o/r_i)}$.

- **Strengths**: no moving parts, and works for liquids, slurries, and granulates.
- **Limitations**: sensitive to changes in dielectric constant and to coating of the probe. RF admittance designs reduce coating errors by measuring conductance and capacitance and using shield drive.

#### Magnetostrictive Level Transmitters

A float with a permanent magnet slides along a waveguide wire. A current pulse generates a magnetic field around the wire. Where the field meets the float's magnet field, a torsional strain pulse is created and travels back to the sensor head. The level is computed from the time between the start pulse and the return pulse:

$$h = v\,t$$

where $v$ is the propagation velocity of the strain wave in the wire (on the order of 2,800 m/s, which varies with the wire alloy).

- **Strengths**: very high resolution and repeatability. Multiple floats can be used for interface and level measurement with temperature compensation. Commonly used in custody-transfer-type applications.
- **Limitations**: the float must be compatible with the media density, and buildup or magnetic debris can interfere.

#### Float-and-Tape, Servo, and Magnetic Level Gauges

- **Float-and-tape gauges** use a float attached to a tape or cable, with a drive and counterweight mechanism that converts motion to a signal.
- **Servo gauges** use a displacer suspended by a wire on a servo-controlled drum. A servo motor keeps the displacer at the liquid surface, and the drum rotation gives the level. This suits high-accuracy tank gauging.
- **Magnetic level gauges (MLG)** use a float in a chamber attached to the vessel. Magnetic flaps or a magnet-follower give a visual indication and can be paired with a GWR or magnetostrictive transmitter. This suits high-pressure, high-temperature, or hazardous liquids.

#### Radiometric (Nuclear) Level Measurement

A gamma source (often Cs-137 or Co-60) on one side of the vessel and a detector on the other measure the attenuation of radiation. Attenuation follows the Beer–Lambert law:

$$I = I_0\,e^{-\mu \rho x}$$

where $I_0$ is the unattenuated intensity, $\mu$ the mass absorption coefficient, $\rho$ the density of the material, and $x$ the path length. As the level rises, more of the beam path is blocked and detected intensity falls.

- **Strengths**: completely non-invasive, so it handles extreme conditions (high pressure, high temperature, corrosive, abrasive, or very difficult slurries).
- **Limitations**: regulatory licensing, safety procedures, source handling and disposal, and cost. Use it when other technologies are unsuitable.

#### Laser and Optical Time-of-Flight

A laser pulse measures the distance to the material surface. It is used for opaque solids, silos with heavy dust (compared with ultrasonic), and long ranges. Dust and condensation on the optics can limit performance.

#### Load Cells (Weight-Based Level)

Load cells under or on the supports of a vessel measure the total weight. Net material weight is $W - W_{tare}$. If material density and tank cross-section are known:

$$h = \frac{W - W_{tare}}{\rho\,A\,g}$$

for a weight force in newtons (or directly in mass units without $g$).

- **Strengths**: independent of dielectric, foam, vapors, or surface conditions, and gives mass directly, which suits batching and inventory.
- **Limitations**: piping and external loads add error, and the method needs careful mechanical design. Wind or vibration can affect it.

### Geometry: Converting Level to Volume

For vertical cylindrical tanks of radius $r$:

$$V = \pi r^2 h$$

For horizontal cylindrical tanks of length $L$, radius $r$, and liquid height $h$:

$$V = L\left[r^2\arccos\!\left(\frac{r-h}{r}\right) - (r-h)\sqrt{2rh - h^2}\right]$$

For non-uniform tanks (cones, dished heads, spheres), strapping tables or a lookup/interpolation table in the PLC are used to convert level to volume.

### Selection Criteria

**Technology Selection Flow**

```mermaid
flowchart TD
    A["Define requirement"] --> B{"Alarm or ON/OFF only?"}
    B -- Yes --> C{"Medium type?"}
    B -- No --> D{"Contact with process acceptable?"}
    C -- "Clean conductive liquid" --> C1["Conductive probe or float switch"]
    C -- "Varied liquids / slurries" --> C2["Vibrating fork"]
    C -- "Bulk solids" --> C3["Rotary paddle, capacitance, or vibrating rod"]
    D -- Yes --> E{"High accuracy or interface needed?"}
    D -- No --> F{"Foam, steam, dust, or vacuum?"}
    E -- Yes --> E1["Guided wave radar or magnetostrictive"]
    E -- No --> E2["Hydrostatic, DP, or capacitance"]
    F -- "Harsh conditions" --> F1["Radar 80 GHz or radiometric"]
    F -- "Mild conditions" --> F2["Ultrasonic or 26 GHz radar"]
```

**Technology Comparison Matrix**

Accuracy figures are typical and vary by vendor and model. Verify against the datasheet.

| Technology | Contact | Typical Accuracy | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Float switch | Yes | Point only | Cheap, simple | Moving parts, density limits |
| Vibrating fork | Yes | Point only | Insensitive to many properties | Very viscous media |
| Hydrostatic | Yes | ~0.1–0.5% of span | Simple, robust | Density dependent |
| DP | Yes | ~0.1–0.5% of span | Pressurized tanks | Impulse line issues |
| Ultrasonic | No | ~0.25–0.5% of range | Low cost, non-contact | Foam, vapors, temperature |
| Non-contact radar | No | ~±1–5 mm | Process-condition tolerant | Cost, low-$\varepsilon_r$ media |
| GWR | Yes | ~±2–5 mm | Interface capability, narrow vessels | Coating, low-$\varepsilon_r$ media |
| Capacitance | Yes | ~1% of span | Versatile | Dielectric changes, coating |
| Magnetostrictive | Yes | ~sub-mm to 1 mm | High resolution | Float compatibility |
| Radiometric | No | ~1% | Extreme conditions | Licensing, cost |
| Load cells | No | Varies | Mass-based | Mechanical installation |

### PLC Interfacing

**Signal Chain**

```mermaid
flowchart LR
    S["Sensor / Transmitter"] --> W["4-20 mA, HART, or Fieldbus"]
    W --> AI["PLC Analog Input Module"]
    AI --> SC["Scaling to engineering units"]
    SC --> F["Filtering and validation"]
    F --> L["Alarm logic / PID / Sequencing"]
    L --> O["Pumps, valves, annunciators, HMI"]
```

#### Discrete Point Sensors

- Connect to digital input modules (24 VDC sinking or sourcing, or relay contacts).
- Use **normally closed (NC)** contacts for critical alarms or trips, so that a broken wire or loss of power is interpreted as an alarm (fail-safe design).
- For PNP/NPN sensors, match the polarity to the input module type.
- Debounce inputs (for example, a 1–5 s on-delay timer) on turbulent liquids.

#### Analog Sensors (4–20 mA)

- **Two-wire loop-powered** transmitters draw power from the loop (typically 24 VDC) and signal by varying current.
- The live zero (4 mA) allows detection of wire breaks, since 0 mA indicates a fault.
- **NAMUR NE43** defines a normal measuring range of about 3.8–20.5 mA, with fault signaling below 3.6 mA or above 21 mA.
- **HART** superimposes a digital signal on the 4–20 mA loop for configuration and diagnostics.
- Analog modules convert current to integer counts, and the count range is module-specific (for example, a normalized range of 0–27648 for 4–20 mA on some PLC families). Always consult the module manual.

#### Digital and Fieldbus Interfaces

- **IO-Link**: point-to-point digital communication for compact sensors (for example, vibrating forks and capacitive sensors), with parameterization and diagnostics.
- **PROFIBUS PA, FOUNDATION Fieldbus, PROFINET, EtherNet/IP, Modbus RTU/TCP**: provide the value, status, and diagnostics of the transmitter over the network.
- Digital interfaces avoid analog conversion error, but require network configuration and device description files (GSD, EDDL, FDI, or EDS).

### Scaling Formula

For a raw count $x$ between $x_{min}$ (4 mA) and $x_{max}$ (20 mA), mapped to engineering units $EU_{min}$ to $EU_{max}$:

$$EU = EU_{min} + \frac{x - x_{min}}{x_{max} - x_{min}}\,(EU_{max} - EU_{min})$$

To compute the loop current from counts:

$$I_{mA} = 4 + 16\,\frac{x - x_{min}}{x_{max} - x_{min}}$$

### Example: Level Transmitter Function Block (Structured Text)

This IEC 61131-3 function block converts raw counts to level, performs NE43-style diagnostics, and applies a first-order filter. The count values are module-specific, so adjust them to your hardware.

```iecst
FUNCTION_BLOCK FB_LevelTransmitter
VAR_INPUT
    iRaw        : INT;            // Raw analog input counts
    rRawAt4mA   : REAL := 0.0;    // Counts at 4 mA (module-specific)
    rRawAt20mA  : REAL := 27648.0;// Counts at 20 mA (module-specific)
    rLRV        : REAL := 0.0;    // Level at 4 mA (m)
    rURV        : REAL := 4.0;    // Level at 20 mA (m)
    rFilterTc   : REAL := 2.0;    // Filter time constant (s)
    rCycleTime  : REAL := 0.1;    // Task cycle time (s)
END_VAR
VAR_OUTPUT
    rLevel      : REAL;           // Filtered level (m)
    rPercent    : REAL;           // Level as % of span
    bWireBreak  : BOOL;           // Below ~3.6 mA
    bOverRange  : BOOL;           // Above ~21 mA
    bFault      : BOOL;           // Any signal fault
END_VAR
VAR
    rmA         : REAL;
    rLevelRaw   : REAL;
    rAlpha      : REAL;
    bInit       : BOOL := FALSE;
END_VAR

// Convert counts to loop current
rmA := 4.0 + 16.0 * (INT_TO_REAL(iRaw) - rRawAt4mA) / (rRawAt20mA - rRawAt4mA);

// NAMUR NE43-style diagnostics
bWireBreak := rmA < 3.6;
bOverRange := rmA > 21.0;
bFault     := bWireBreak OR bOverRange;

IF NOT bFault THEN
    // Scale and clamp to the configured span
    rLevelRaw := rLRV + (rmA - 4.0) / 16.0 * (rURV - rLRV);
    rLevelRaw := LIMIT(rLRV, rLevelRaw, rURV);

    // First-order low-pass filter (exponential smoothing)
    rAlpha := rCycleTime / (rFilterTc + rCycleTime);
    IF NOT bInit THEN
        rLevel := rLevelRaw;
        bInit  := TRUE;
    ELSE
        rLevel := rLevel + rAlpha * (rLevelRaw - rLevel);
    END_IF

    rPercent := 100.0 * (rLevel - rLRV) / (rURV - rLRV);
END_IF
// On fault the last good value is held; the consuming logic must check bFault.
END_FUNCTION_BLOCK
```

**Key Points**

- Always test `bFault` before using the level value in control or trips.
- The filter time constant must be smaller than the shortest process change you need to detect. Excessive filtering delays alarms.
- Holding the last good value on fault is a design choice. Some applications require forcing outputs to a safe state instead.

### Alarm Logic with Hysteresis

```iecst
FUNCTION_BLOCK FB_LevelAlarms
VAR_INPUT
    rPV    : REAL;          // Valid level (m)
    bValid : BOOL;          // TRUE when the signal is healthy
    rHH, rH, rL, rLL : REAL; // Setpoints (m)
    rHyst  : REAL := 0.05;  // Hysteresis (m)
END_VAR
VAR_OUTPUT
    bHH, bH, bL, bLL : BOOL;
END_VAR

IF bValid THEN
    // High alarms: set at or above the setpoint, clear below setpoint minus hysteresis
    IF rPV >= rHH THEN bHH := TRUE; ELSIF rPV < (rHH - rHyst) THEN bHH := FALSE; END_IF
    IF rPV >= rH  THEN bH  := TRUE; ELSIF rPV < (rH  - rHyst) THEN bH  := FALSE; END_IF
    // Low alarms: set at or below the setpoint, clear above setpoint plus hysteresis
    IF rPV <= rL  THEN bL  := TRUE; ELSIF rPV > (rL  + rHyst) THEN bL  := FALSE; END_IF
    IF rPV <= rLL THEN bLL := TRUE; ELSIF rPV > (rLL + rHyst) THEN bLL := FALSE; END_IF
END_IF
END_FUNCTION_BLOCK
```

### Control Strategies Using Level

#### ON/OFF (Bang-Bang) Control with Lead/Lag Pumps

```iecst
PROGRAM PRG_SumpControl
VAR
    fbLvl       : FB_LevelTransmitter;
    iAIN        : INT;                  // Mapped analog input
    bFloatHigh  : BOOL;                 // Backup float switch (NC, TRUE = healthy/not alarm)
    bFloatLow   : BOOL;                 // Backup low float (TRUE = liquid present)
    rStartLead  : REAL := 1.8;          // m
    rStartLag   : REAL := 2.4;          // m
    rStopAll    : REAL := 0.8;          // m
    rDryRunTrip : REAL := 0.5;          // m
    bPump1Run, bPump2Run : BOOL;
    bLeadIs1    : BOOL := TRUE;         // Lead selector for alternation
    bLeadCall, bLagCall, bTripDry : BOOL;
    bPrevLeadCall : BOOL;
END_VAR

fbLvl(iRaw := iAIN);

IF NOT fbLvl.bFault THEN
    // Level-based demand with built-in hysteresis between start and stop levels
    IF fbLvl.rLevel >= rStartLead THEN bLeadCall := TRUE; END_IF
    IF fbLvl.rLevel >= rStartLag  THEN bLagCall  := TRUE; END_IF
    IF fbLvl.rLevel <= rStopAll   THEN bLeadCall := FALSE; bLagCall := FALSE; END_IF
    bTripDry := fbLvl.rLevel <= rDryRunTrip;
ELSE
    // Degraded mode: rely on discrete backup switches
    bLeadCall := NOT bFloatHigh;   // high float active -> call lead pump
    bLagCall  := FALSE;
    bTripDry  := NOT bFloatLow;    // no liquid at low float -> dry-run trip
END_IF

// Alternate the lead pump after each pumping cycle
IF bPrevLeadCall AND NOT bLeadCall THEN
    bLeadIs1 := NOT bLeadIs1;
END_IF
bPrevLeadCall := bLeadCall;

// Pump commands with dry-run protection
bPump1Run := NOT bTripDry AND ((bLeadIs1 AND bLeadCall) OR (NOT bLeadIs1 AND bLagCall));
bPump2Run := NOT bTripDry AND ((NOT bLeadIs1 AND bLeadCall) OR (bLeadIs1 AND bLagCall));
END_PROGRAM
```

**Output** (behavior summary): With the level rising from 0.7 m, no pump runs until 1.8 m, when the lead pump starts. If the level continues to 2.4 m, the lag pump also starts. Both stop at 0.8 m, and the lead/lag roles swap on the next cycle. If the transmitter fails, the program falls back to the discrete floats.

#### PID Control

For continuous level control (for example, holding a surge tank at 50%), the level is the process variable (PV) and a control valve or variable-speed pump is the manipulated output.

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

where $e = SP - PV$ (for a direct-acting loop, the error sign is chosen according to the actuator action).

- Level is an **integrating process** (the tank accumulates the net inflow), so tuning methods for integrating processes apply.
- **Averaging level control** uses low gain, and often only P or PI action, to smooth downstream flow disturbances while keeping the level within limits.
- Avoid derivative action on noisy level signals unless the signal is well filtered.

### Safety Considerations

- **Overfill protection**: an independent high-high level sensor and trip path, separate from the basic control sensor, is common practice. Standards such as IEC 61511 (functional safety for the process industry) and API 2350 (overfill protection for storage tanks) guide such designs.
- **Redundancy and voting**: safety functions may use 1oo2 or 2oo3 voting across independent sensors to balance spurious trips and availability.
- **Diversity**: using different measurement principles (for example, radar plus a vibrating fork) reduces common-cause failures.
- **Fail-safe wiring**: choose the output logic so the de-energized state initiates the safe action.
- **Hazardous areas**: devices must be certified for the zone or division (ATEX, IECEx, NEC/CEC). Intrinsically safe loops need barriers or isolators and a verified entity-parameter match.
- **SIL ratings**: a safety transmitter's certification and proof-test interval must support the required Safety Integrity Level.
- **Radiometric devices**: need radiation-protection compliance and licensing.

### Installation, Commissioning, and Calibration

#### Installation Guidelines

- **Ultrasonic and radar**: mount perpendicular to the surface, away from the tank wall, inlet streams, ladders, agitators, and welds. Respect the minimum distance and the blocking distance. Use the correct nozzle (length and diameter) for the antenna.
- **GWR and capacitance**: keep probes away from the wall (or ensure they are properly referenced) and avoid contact with metallic internals. Secure the probe end if turbulence is expected.
- **DP and hydrostatic**: install impulse lines with proper slope and isolation valves. Use a manifold for zeroing. Consider heat tracing for freezing conditions.
- **Stilling wells and bypass chambers**: reduce the effect of turbulence and foam on measurements.

#### Commissioning Steps

1. Verify wiring, loop power, and polarity.
2. Configure LRV, URV, units, damping, and failure mode (for example, fail-high, fail-low, or hold).
3. Enter tank geometry, reference height (empty distance), and medium parameters (such as dielectric constant for radar).
4. Perform an empty/full or two-point calibration where possible, and compare against a reference (dip stick, sight glass, or strapping data).
5. For radar and ultrasonic, record the echo curve and apply false-echo suppression (mapping).
6. Verify PLC scaling by injecting a loop calibrator signal (4, 8, 12, 16, 20 mA) and checking the HMI values.
7. Test alarm setpoints and the fail-safe behavior (simulate wire break and over-range).

### Troubleshooting

| Symptom | Possible Cause | Typical Action |
| --- | --- | --- |
| Reading stuck at a fixed value | False echo (radar/ultrasonic), blocked impulse line, frozen float | Re-map the echo curve, clear lines, inspect mechanical parts |
| Erratic or noisy reading | Turbulence, foam, electrical noise, or poor shielding | Add damping or stilling well, check grounding and shielding |
| Reading drifts with temperature | Uncompensated sound speed (ultrasonic), density changes (hydrostatic/DP) | Verify temperature sensor, compensate density |
| 0 mA or below 3.6 mA | Wire break, loop power loss, sensor failure | Check wiring, power supply, terminals |
| Level reading high when empty | Buildup on probe or antenna, condensation | Clean, use buildup-compensating probe, heat or purge |
| Switch chatters at setpoint | Turbulence or no hysteresis | Add on-delay or dead band, relocate the sensor |
| Offset between PLC and local gauge | Wrong LRV/URV or scaling mismatch | Recheck module scaling and transmitter range |

### Worked Examples

#### Example: Hydrostatic Range Calculation

A water tank ($\rho = 1000$ kg/m³) must be measured over 0–4 m with a gauge-pressure transmitter mounted at the tank bottom.

$$P_{max} = \rho g h = 1000 \times 9.80665 \times 4 \approx 39{,}227\ \text{Pa} \approx 39.23\ \text{kPa}$$

Set the transmitter range to 0–39.23 kPa for 4–20 mA. At a measured current of 12 mA (50% of span), the level is 2.0 m.

#### Example: Ultrasonic Distance and Temperature Effect

A sensor is mounted 5.0 m above the tank bottom. At 20 °C, the speed of sound is $c \approx 331.3 + 0.606(20) = 343.4$ m/s. The echo returns after 11.66 ms:

$$d = \frac{343.4 \times 0.01166}{2} \approx 2.00\ \text{m}, \qquad h = 5.0 - 2.00 = 3.00\ \text{m}$$

If the air warms to 40 °C but the sensor lacks compensation, the actual speed rises to $c = 331.3 + 0.606(40) \approx 355.5$ m/s. The distance error is about $355.5/343.4 - 1 \approx 3.5\%$, so a 2 m distance would be misread by about 7 cm. This is why temperature compensation matters.

#### Example: FMCW Beat Frequency

For a sweep bandwidth $B = 2$ GHz, sweep time $T_s = 1$ ms, and a surface 10 m away:

$$f_b = \frac{2(10)}{3\times10^{8}}\cdot\frac{2\times10^{9}}{10^{-3}} \approx 133.3\ \text{kHz}$$

The device's signal processor identifies this frequency component and converts it back to distance.

#### Example: Horizontal Tank Volume

A horizontal cylindrical tank has $r = 1$ m and $L = 5$ m. At half full ($h = r = 1$ m), the formula gives:

$$V = 5\left[1^2 \arccos(0) - 0\right] = 5 \cdot \frac{\pi}{2} \approx 7.85\ \text{m}^3$$

This is exactly half of the total volume $\pi r^2 L \approx 15.71$ m³, as expected.

### Best Practices

- Choose the measurement principle based on the **process conditions first**, then on cost.
- Keep the **control** sensor separate from the **safety** sensor.
- Use **live-zero 4–20 mA** with HART or fieldbus diagnostics where possible.
- Implement **signal validation** in the PLC (range checks, rate-of-change limits, and comparison between redundant sensors).
- Apply **hysteresis and timers** to all level-based discrete decisions.
- Document **calibration data, echo maps, and tank strapping tables**, and review them periodically.
- Perform periodic **proof tests** on safety-related level devices according to the SIL verification plan.
- Behavior and specifications vary by manufacturer, model, firmware, and installation conditions, so verify details against the actual device documentation.

**Conclusion**

Level measurement technologies range from simple float switches to advanced radar, magnetostrictive, and radiometric systems. A sound design balances the physics of the measurement (pressure, time of flight, capacitance, buoyancy, radiation attenuation) with the properties of the medium and the vessel, and then integrates the signal into the PLC through proper scaling, filtering, diagnostics, and fail-safe logic. Combining the right sensor with robust PLC programming gives reliable control, accurate inventory, and safe operation.

**Related Topics**

- Pressure and Differential Pressure Transmitters
- Analog Signal Conditioning and 4–20 mA Loops
- HART, IO-Link, and Fieldbus Device Integration
- Intrinsic Safety and Hazardous-Area Wiring
- Safety Instrumented Functions and SIL Verification
- PID Tuning for Integrating Processes
- Flow Measurement Technologies
- Temperature Compensation and Density Correction
- Tank Strapping Tables and Volume Calculation
- Alarm Management and HMI Level Visualization