## Magnetic and Reed Sensors

### Introduction

**Magnetic sensors** detect the presence, position, or motion of a magnet (or, in some designs, a ferromagnetic object) through its magnetic field, and report it as an electrical signal that a PLC reads on a discrete or analog input. They are non-contact devices, and the magnetic field passes through non-magnetic materials such as aluminum, brass, stainless steel (austenitic grades), plastic, glass, and wood. This allows a sensor to detect a magnet inside a sealed cylinder barrel, a non-ferrous tank wall, or a closed door frame.

The most common technologies in industrial automation are:

- **Reed switches and reed sensors**: a mechanical contact pair sealed in glass, closed or opened by a magnetic field.
- **Hall-effect sensors**: a semiconductor element that produces a voltage proportional to the perpendicular magnetic flux density.
- **Magnetoresistive (MR) sensors**: elements whose resistance changes with the magnetic field. These include anisotropic (AMR), giant (GMR), and tunnel (TMR) types.
- **Variable reluctance (VR) and inductive-magnetic pickups**: coils that generate a voltage when a ferrous tooth passes a magnet and pole piece, used for speed measurement.
- **Magnetostrictive and magnetic-encoder sensors**: used for continuous position and angle measurement.

**Key Points**

- A magnetic sensor responds to **field strength and direction**, not distance directly. Switching distance depends on the magnet's size, grade, orientation, and the sensor's sensitivity.
- Reed contacts are **mechanical**. They tolerate no switching of high inductive or capacitive loads without protection, and they have a finite contact life.
- Hall-effect and MR sensors are **solid state**, with no contact wear, higher switching speed, and a built-in electronic output (PNP, NPN, or analog).
- Strong external fields, nearby ferromagnetic material, and neighboring magnets can shift or cause false switching.
- Output polarity (PNP or NPN) must match the PLC input type (sinking or sourcing).
- Ranges, ratings, and speeds quoted here are typical values. Behavior varies by manufacturer and model, so consult the datasheet.

---

### Magnetic Fundamentals for Sensing

#### Field Quantities

| Quantity | Symbol | Unit | Meaning |
| --- | --- | --- | --- |
| Magnetic flux density | $B$ | tesla (T), gauss (G) | Field strength at a point. $1\ \text{T} = 10\,000\ \text{G}$ |
| Magnetic field strength | $H$ | A/m, oersted (Oe) | Field produced by currents or magnets, independent of the medium |
| Magnetic flux | $\Phi$ | weber (Wb) | Total flux through an area |
| Permeability | $\mu = \mu_0 \mu_r$ | H/m | How readily a material supports a field |

In free space or air, flux density and field strength relate by:

$$B = \mu_0 H, \qquad \mu_0 = 4\pi \times 10^{-7}\ \text{H/m}$$

Reed sensor datasheets often express sensitivity in **ampere-turns (AT)**, which describes the magnetomotive force needed to operate the contact, as if the magnet's field were produced by a coil.

#### Field of a Permanent Magnet

The field of a magnet falls off rapidly with distance. For a small magnet on its axis at a distance $x$ that is large compared with the magnet's dimensions, the dipole approximation gives:

$$B(x) \approx \frac{\mu_0}{4\pi}\cdot\frac{2m}{x^3}$$

where $m$ is the magnetic dipole moment of the magnet. The $1/x^3$ dependence means that **doubling the gap reduces the field to about one eighth**, which is why switching distance is so sensitive to small changes in mounting gap.

**Example: Field reduction with gap**

A magnet produces 20 mT at a 10 mm gap. Under the dipole approximation, at 20 mm:

$$B(20) \approx 20 \times \left(\frac{10}{20}\right)^3 = 2.5\ \text{mT}$$

**Output:** the field falls to about 2.5 mT, an eight-fold reduction. [Inference: this is a far-field estimate. For larger magnets at short gaps, the decay is slower than $1/x^3$, so use the magnet or sensor manufacturer's operating-distance chart.]

#### Magnet Types

| Magnet material | Characteristics | Typical use |
| --- | --- | --- |
| Neodymium-iron-boron (NdFeB) | Strongest, lower maximum temperature (commonly 80 to 200 °C depending on grade), corrodes without coating | Compact actuators, long switching distances |
| Samarium-cobalt (SmCo) | Strong, good high-temperature stability, corrosion resistant, brittle | Elevated-temperature areas |
| Alnico | Good temperature stability, easily demagnetized | Older designs, some cylinder pistons |
| Ferrite (ceramic) | Weaker, inexpensive, corrosion resistant | Larger actuators, door switches |
| Bonded or plastic-bonded magnets | Moldable shapes, moderate strength | Cylinder piston rings, integrated actuators |

Magnetic material can demagnetize with heat above its limit, with strong opposing fields, and with mechanical shock for some types, so verify the magnet's rating against the application.

---

### Reed Switches and Reed Sensors

#### Construction and Operation

A **reed switch** consists of two thin ferromagnetic blades (reeds), usually a nickel-iron alloy with contact plating (rhodium, ruthenium, or gold), sealed in a glass capsule filled with inert gas or held under vacuum. When a magnetic field of sufficient strength acts along the axis of the capsule, the overlapping blade ends become opposite magnetic poles and attract each other, so the contacts close (a normally open type). When the field falls below the release level, the blades' spring force separates them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Reed Switch Operation (svg_diagram)</text>
<rect x="150" y="70" width="400" height="50" rx="25" fill="none" stroke="#888" stroke-width="2" />
<text x="350" y="62" text-anchor="middle" fill="currentColor">Sealed glass capsule (inert gas)</text>
<line x1="60" y1="95" x2="330" y2="95" stroke="#888" stroke-width="3" />
<line x1="372" y1="95" x2="640" y2="95" stroke="#888" stroke-width="3" />
<text x="90" y="85" fill="currentColor">Reed 1</text>
<text x="590" y="85" fill="currentColor">Reed 2</text>
<text x="350" y="150" text-anchor="middle" fill="currentColor">Contact gap (open without field)</text>
<rect x="260" y="190" width="60" height="30" fill="none" stroke="#888" stroke-width="2" />
<text x="290" y="210" text-anchor="middle" fill="currentColor">N</text>
<rect x="320" y="190" width="60" height="30" fill="none" stroke="#888" stroke-width="2" />
<text x="350" y="210" text-anchor="middle" fill="currentColor">S</text>
<text x="480" y="210" fill="currentColor">Magnet along capsule axis</text>
<line x1="350" y1="186" x2="350" y2="124" stroke="#888" stroke-width="2" stroke-dasharray="4,4" marker-end="url(#ma)" />
<text x="360" y="170" fill="currentColor">Field closes contacts</text>
</svg>

#### Contact Forms

| Form | Description | Notes |
| --- | --- | --- |
| Form A (SPST-NO) | Normally open, closes in a field | Most common, used in position sensors |
| Form B (SPST-NC) | Normally closed, opens in a field | Uses a bias magnet to hold the contact closed, less common |
| Form C (SPDT) | Changeover contact | Has a third blade, a larger capsule, and lower sensitivity |

#### Key Reed Parameters

| Parameter | Meaning |
| --- | --- |
| **Pull-in (operate) value** | Field (AT or mT) at which the contacts close |
| **Drop-out (release) value** | Field at which the contacts open, always lower than pull-in |
| **Hysteresis** | The difference between pull-in and drop-out, which prevents chatter |
| **Contact resistance** | Typically tens of milliohms when closed |
| **Operate and release time** | Typically about 0.2 to 1 ms for the contact to close, plus bounce time |
| **Bounce time** | Closing is followed by brief bounce, usually a fraction of a millisecond to about a millisecond |
| **Switching power, voltage, and current** | Maximum load ratings (for example, 10 W, 100 V, 0.5 A for a small reed, but ratings vary widely) |
| **Contact life** | Depends heavily on load, from about $10^6$ operations at full rated load up to $10^9$ or more at low (dry-circuit) loads |
| **Insulation resistance** | Very high in the open state, on the order of $10^{10}\ \Omega$ or more |

Reed contacts have an essentially zero off-state leakage current, which gives them an advantage over 2-wire solid-state sensors that draw residual current.

#### Reed Sensor Housings and Electronics

A bare reed switch is fragile. Industrial **reed sensors** place the capsule in a molded housing with a cable or connector, and often add:

- An **LED** to indicate switching.
- A **protection circuit**, such as a series resistor and a freewheeling or Zener diode, to limit inrush and inductive kick.
- A **transistor output stage** (in some "electronic reed" designs that use the reed only for switching a small current and a transistor for the load).
- Overmolding for IP67 protection against moisture and vibration.

Wiring options include 2-wire (series with the load, as with a switch) and 3-wire PNP or NPN types with the reed driving a transistor.

#### Protecting Reed Contacts

Reed contacts weld, stick, or erode when they switch high inrush or inductive loads. Typical protective measures are:

| Load type | Risk | Protection |
| --- | --- | --- |
| Inductive (relay coil, solenoid) | Voltage spike on opening causes arcing | Flyback diode across the load (DC) or an RC snubber or varistor (AC) |
| Capacitive (long cable, filter) | Inrush current on closing | Series resistor to limit peak current |
| Incandescent lamp | Cold-filament inrush up to 10 times nominal | Series resistor or use a different switching device |
| High current | Contact welding | Use the reed only to pilot a relay or transistor |

**Example: Series resistor for a cable capacitance**

A reed contact switches 24 V through a long cable with $C = 100\ \text{nF}$, and the maximum recommended closing current is 0.5 A. The worst-case peak current at closure is $V/R$, so:

$$R \ge \frac{V}{I_{max}} = \frac{24}{0.5} = 48\ \Omega$$

**Output:** a series resistor of about 50 Ω or higher limits the inrush to the rated value. Check that the resistor does not drop too much voltage at the normal load current.

---

### Hall-Effect Sensors

#### Principle

When current $I$ flows through a thin semiconductor plate and a magnetic field with a perpendicular component $B$ crosses it, charge carriers are deflected and a transverse **Hall voltage** appears across the plate:

$$V_H = \frac{I\,B}{n\,q\,t}$$

where $n$ is the carrier density, $q$ the elementary charge, and $t$ the plate thickness. The raw Hall voltage is small (typically microvolts to millivolts), so an integrated circuit adds amplification, temperature compensation, offset cancellation, and a threshold or analog stage.

The element responds to the field component **perpendicular to the chip surface**, and the sign of the voltage depends on field direction (north or south pole facing the sensor).

#### Hall Sensor Types

| Type | Output behavior | Typical use |
| --- | --- | --- |
| **Switch (unipolar)** | Operates with one pole (for example, south), releases when the field falls | Simple presence detection, one magnet orientation |
| **Latch (bipolar)** | Operates with one pole, stays on until the opposite pole is applied | Brushless-motor commutation, rotation direction with alternating poles |
| **Omnipolar** | Operates for either pole | Position detection with unknown magnet orientation |
| **Linear (analog)** | Output voltage proportional to field | Distance and position, current sensing, analog position |
| **Digital with hysteresis** | Internal operate point $B_{OP}$ and release point $B_{RP}$ | Industrial switching sensors |

For a switching Hall sensor, the **operate point** $B_{OP}$ is the field at which the output turns on, and the **release point** $B_{RP}$ is the field at which it turns off. The difference $B_{hys} = B_{OP} - B_{RP}$ is the hysteresis.

For a linear Hall sensor, the output is approximately:

$$V_{out} = V_{quiescent} + S \cdot B$$

where $S$ is the sensitivity (for example, a few mV/G) and $V_{quiescent}$ is the output at zero field, commonly half the supply voltage for a bipolar-field sensor.

**Example: Linear Hall position estimate**

A linear Hall sensor on a 5 V supply has $V_{quiescent} = 2.5\ \text{V}$ and $S = 5\ \text{mV/G}$. The measured output is 3.1 V.

$$B = \frac{3.1 - 2.5}{0.005} = 120\ \text{G} = 12\ \text{mT}$$

**Output:** the field is 12 mT. Use the magnet's field-versus-distance curve to convert this to a gap. Because the curve is nonlinear, calibrate the sensor on the real assembly.

#### Industrial Hall-Effect Proximity Sensors

Industrial Hall sensors package the chip in a threaded or rectangular housing with a PNP or NPN output, LED, and M8 or M12 connector. They respond to magnets placed on a moving part and have no contact wear. Switching frequencies range from hundreds of Hz to tens of kHz, depending on the model.

---

### Magnetoresistive Sensors

Magnetoresistive (MR) sensors change electrical resistance with magnetic field.

| Type | Principle | Characteristics |
| --- | --- | --- |
| **AMR** (anisotropic) | Resistance of a permalloy film varies with the angle between current and magnetization | Good sensitivity, used for angle and position with a rotating magnet |
| **GMR** (giant) | Resistance changes in layered magnetic and non-magnetic films | High sensitivity, used in compact switches and encoders |
| **TMR** (tunnel) | Tunneling current across a thin insulating barrier depends on magnetization alignment | Very high sensitivity, low power |

MR sensors are generally more sensitive than Hall elements, so they can detect weaker magnets at larger gaps. They are widely used for **cylinder position sensing**, linear and rotary magnetic encoders, and speed sensing.

---

### Variable Reluctance and Magnetic Pickup Sensors

A **variable reluctance (VR) sensor** (also called a magnetic pickup) contains a permanent magnet and a coil. When a ferromagnetic tooth passes the pole piece, the magnetic flux through the coil changes, and a voltage is induced according to Faraday's law:

$$e = -N\frac{d\Phi}{dt}$$

where $N$ is the number of coil turns. The output is an AC signal whose **frequency** equals the tooth-passing rate and whose **amplitude** increases with speed and decreases with air gap.

- It needs **no power supply**, because the sensor is passive.
- Output amplitude is near zero at very low speed, so these sensors are poor for standstill or very low-speed detection.
- The signal usually requires a signal conditioner or a dedicated PLC input to produce a clean digital pulse train.

The rotational speed from a toothed wheel with $Z$ teeth and measured frequency $f$ is:

$$n = \frac{60\,f}{Z}\ \text{rpm}$$

**Example:** a 60-tooth gear measured at 1500 Hz:

$$n = \frac{60 \times 1500}{60} = 1500\ \text{rpm}$$

**Output:** the shaft runs at 1500 rpm.

Active Hall and MR speed sensors, in contrast, give a digital output down to zero speed and are often preferred where standstill detection is needed.

---

### Common Applications

| Application | Sensor type | Notes |
| --- | --- | --- |
| Pneumatic and hydraulic **cylinder end-position and intermediate position** | Reed or Hall/MR sensor on a T-slot or tie-rod, with a magnet on the piston | The most common use. Barrel must be non-ferromagnetic |
| **Door and guard position** (non-safety) | Reed or Hall switch with a magnet actuator | Safety guarding requires certified coded or safety magnetic switches |
| **Level detection** | Float with an internal magnet moving along a stem with reed or Hall elements | Used in tanks and sumps, with chain-of-reed level sensors |
| **Flow and speed** | Magnet on a paddle or turbine, with a reed or Hall pickup | Rotary flow meters, wheel speed |
| **Rotary and linear position** | Hall or MR encoders, magnetostrictive transducers | Absolute or incremental position |
| **Gear tooth and speed detection** | VR, Hall, or MR gear-tooth sensors | Needs a ferrous toothed wheel (and a bias magnet in the sensor) |
| **Conveyor object detection** | Magnet-tagged carriers, with a Hall or reed sensor | Used in transport systems and pallets |
| **Sealed or hazardous locations** | Reed sensors behind a wall, with certified models for hazardous areas | Detects through non-magnetic barriers |

#### Cylinder Position Sensing

Cylinders designed for sensing contain a **magnet ring** on the piston. A sensor mounted on the cylinder body detects the magnet as the piston passes, which gives an end-of-stroke signal without a mechanical switch.

Practical points:

- The cylinder barrel should be aluminum, brass, stainless steel, or plastic. A ferromagnetic steel barrel shunts the field and prevents sensing.
- Sensor position along the barrel sets the switching point. Intermediate positions are possible with additional sensors.
- Sensors differ for **T-slot**, **C-slot**, **dovetail**, **round-body**, and **tie-rod** cylinder profiles, so match the mounting style to the cylinder.
- Piston-magnet strength limits the choice of sensor. Reed sensors need a stronger field, and Hall and MR sensors can respond to weaker magnets.
- Check the switching **hysteresis** and the **piston speed**. A fast piston can pass the sensor's detection zone in a few milliseconds.

**Example: Detection window at piston speed**

A piston moves at $v = 1\ \text{m/s}$, and the sensor's active zone (the length of travel during which the magnet holds the output on) is $L_{zone} = 8\ \text{mm}$.

$$t_{on} = \frac{L_{zone}}{v} = \frac{0.008}{1} = 8\ \text{ms}$$

**Output:** the signal is on for 8 ms during a pass. A PLC input filter of 10 ms or a scan time of 10 ms or more could miss the pulse. For sensors at the end of the stroke, the piston stops inside the zone, so the signal is continuous and this is not an issue. For intermediate-position sensing, use a fast input filter, an interrupt input, or a latch.

---

### Electrical Interface to a PLC

#### Output Types

| Type | Wires | Description |
| --- | --- | --- |
| Reed, 2-wire | 2 | A dry contact in series with the load, with no leakage when open. Polarity matters if an LED or protection circuit is fitted |
| Hall or MR, 3-wire DC | +V, 0 V, output | PNP or NPN transistor output, typically 10 to 30 V DC supply |
| Hall or MR, 2-wire DC | In series with the load | Has residual (leakage) current when off and a voltage drop when on |
| Analog | +V, 0 V, output | 0 to 10 V, 4 to 20 mA, or ratiometric output proportional to field or position |
| IO-Link | 3 or 4 wires | Switching signal plus parameterization and diagnostics |
| Namur (EN 60947-5-6) | 2 | Current-signal type used with an isolating amplifier in hazardous areas |

#### PNP and NPN Compatibility

A **PNP (sourcing)** output switches the positive supply to the signal wire and pairs with a **sinking** PLC input. An **NPN (sinking)** output switches 0 V to the signal wire and pairs with a **sourcing** PLC input. Verify the input module's wiring diagram.

Common DC sensor cable colors: brown (+V), blue (0 V), black (output), and white (second output or function input).

#### Wiring a 2-Wire Reed Sensor With LED

A reed sensor with an LED and a series resistor drops a small voltage and conducts a small current through the LED when closed. When wired in series with a PLC input, check that the input still sees a valid "on" voltage and that the sensor's voltage drop does not prevent switching. Many 2-wire reed sensors with LEDs are **polarity sensitive**, so follow the marking on the cable, because reversing the connection can leave the LED dark or the sensor non-functional.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 270" width="560" height="270" font-family="sans-serif" font-size="13">
<text x="280" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Reed Sensor to PLC Input (svg_diagram)</text>
<line x1="40" y1="60" x2="520" y2="60" stroke="#888" stroke-width="3" />
<text x="40" y="52" fill="currentColor">+24 V DC</text>
<line x1="40" y1="240" x2="520" y2="240" stroke="#888" stroke-width="3" />
<text x="40" y="258" fill="currentColor">0 V</text>
<line x1="110" y1="60" x2="110" y2="100" stroke="#888" stroke-width="2" />
<rect x="80" y="100" width="60" height="70" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="110" y="132" text-anchor="middle" fill="currentColor">Reed</text>
<text x="110" y="150" text-anchor="middle" fill="currentColor">contact</text>
<line x1="110" y1="170" x2="110" y2="150" stroke="#888" stroke-width="2" />
<line x1="140" y1="135" x2="330" y2="135" stroke="#888" stroke-width="2" />
<text x="150" y="125" fill="currentColor">Signal wire</text>
<rect x="330" y="95" width="150" height="80" rx="6" fill="none" stroke="#888" stroke-width="2" />
<text x="405" y="130" text-anchor="middle" fill="currentColor">PLC digital input</text>
<text x="405" y="150" text-anchor="middle" fill="currentColor">(sinking)</text>
<line x1="405" y1="175" x2="405" y2="240" stroke="#888" stroke-width="2" />
<text x="413" y="215" fill="currentColor">Input common</text>
</svg>

---

### Mounting and Installation Guidelines

| Topic | Guidance |
| --- | --- |
| Ferromagnetic material | Keep steel and iron away from the sensor and magnet. Ferromagnetic material nearby diverts the field and changes the switching point, and can hold the sensor on permanently |
| Non-magnetic barriers | Aluminum, brass, austenitic stainless steel, plastic, glass, and wood allow the field to pass. Verify stainless steel grade, because some grades are weakly magnetic |
| Magnet orientation | Align the magnet's polarity and axis with the sensor's sensitive axis. Unipolar Hall sensors respond to only one pole, and reed switches respond best to a field along the capsule axis |
| Gap and alignment | Use the datasheet's operating distance chart and mount with margin. Switching distance varies with magnet strength and temperature |
| Adjacent sensors and magnets | Keep sensors apart, and keep magnets of neighboring axes away from other sensors, to prevent false switching |
| External fields | Keep sensors away from large currents (welding cables, busbars, motor leads), electromagnets, and powerful magnets. Welding fields can trigger reed and Hall sensors |
| Shock and vibration | A reed capsule is glass, so avoid mechanical shock, bending of the leads, and hard impacts. Secure the cable close to the sensor |
| Temperature | Check limits for both the sensor and the magnet. NdFeB loses strength irreversibly above its maximum temperature |
| Cable routing | Separate from motor and VFD power cables, and use shielded cable for long runs or noisy environments |
| Tightening | Use the recommended torque on screw clamps and nuts. Overtightening can damage the housing or crack a reed capsule |
| Ingress protection | Select an IP rating suited to washdown, and seal cable entries |

---

### Selection

```mermaid
flowchart TD
    A["Define target, gap, speed, load and environment"] --> B{"Target is a magnet or can carry one?"}
    B -- "No, ferrous teeth or metal" --> C["Use inductive sensor, or VR / gear-tooth sensor for speed"]
    B -- "Yes" --> D{"Need continuous position or analog output?"}
    D -- "Yes" --> E["Linear Hall, MR, or magnetostrictive sensor"]
    D -- "No, switching only" --> F{"Fast switching, high cycle count, or weak magnet?"}
    F -- "Yes" --> G["Hall or MR solid-state sensor"]
    F -- "No" --> H{"Zero leakage or low-power dry contact needed?"}
    H -- "Yes" --> I["Reed sensor, protect against inrush and inductive loads"]
    H -- "No" --> G
    E --> J["Verify magnet strength, gap, temperature and orientation"]
    G --> J
    I --> J
    J --> K["Choose output: 2-wire or 3-wire, PNP or NPN, connector, IP rating"]
    K --> L["Verify PLC input type, filter time and hazardous-area or safety requirements"]
```

#### Reed Versus Hall/MR Comparison

| Criterion | Reed sensor | Hall or MR sensor |
| --- | --- | --- |
| Switching element | Mechanical contact | Semiconductor |
| Power supply | None needed for a simple 2-wire contact | Requires supply voltage |
| Off-state leakage | Essentially zero | Small residual current for 2-wire types |
| Contact wear and life | Limited, depends on load | No wear, effectively unlimited |
| Switching speed | Slower, with bounce | Faster, no bounce |
| Sensitivity to shock and vibration | More sensitive (glass capsule, moving blades) | More robust |
| Load handling | Can switch AC or DC directly at low power | Transistor output limited to DC, within rating |
| Sensitivity to weak magnets | Needs stronger field | Often more sensitive (especially MR) |
| Polarity of magnet | Usually responds to either pole | Depends on type (unipolar, bipolar, omnipolar) |
| Typical cost | Low | Low to moderate |
| Typical use | Basic position sensing, low-power switching | Industrial cylinders, speed, and position |

---

### PLC Programming Examples

#### Example 1: Cylinder Position Monitoring With Travel-Time Fault Detection (Structured Text)

Two magnetic sensors report cylinder retracted and extended. The program measures the stroke time and flags a fault if the cylinder does not reach its end position, or if both sensors are active at once.

```iecst
PROGRAM CylinderMonitor
VAR
    xRetracted    AT %IX0.0 : BOOL;   // PNP magnetic sensor, TRUE when piston is at the retracted end
    xExtended     AT %IX0.1 : BOOL;   // PNP magnetic sensor, TRUE when piston is at the extended end
    xExtendCmd    AT %QX0.0 : BOOL;   // Valve command: TRUE extends, FALSE retracts
    xFaultReset   AT %IX0.2 : BOOL;

    tonExtendTO   : TON;
    tonRetractTO  : TON;
    xTravelFault  : BOOL;
    xSensorFault  : BOOL;
    tonBoth       : TON;
END_VAR

// Extend timeout: command to extend, but the extended sensor is not reached within 2 s
tonExtendTO(IN := xExtendCmd AND NOT xExtended, PT := T#2s);

// Retract timeout: command to retract, but the retracted sensor is not reached within 2 s
tonRetractTO(IN := NOT xExtendCmd AND NOT xRetracted, PT := T#2s);

// Both end sensors active together is physically impossible, so it indicates a sensor or wiring fault
tonBoth(IN := xRetracted AND xExtended, PT := T#200ms);
xSensorFault := tonBoth.Q;

// Latch the travel fault
IF tonExtendTO.Q OR tonRetractTO.Q THEN
    xTravelFault := TRUE;
END_IF;

IF xFaultReset THEN
    xTravelFault := FALSE;
END_IF;
END_PROGRAM
```

**Output:** `xTravelFault` latches if the piston fails to reach the commanded end within 2 s, and `xSensorFault` goes TRUE if both end sensors are active for 200 ms. The 2 s limit must be set from the real stroke time plus margin. The 200 ms delay absorbs brief overlaps if the sensor zones are wide enough that both could be active near mid-stroke on a short-stroke cylinder, so check the geometry of the actual installation.

#### Example 2: Debouncing a Reed Sensor and Counting Pulses

A reed sensor with a magnet on a rotating paddle produces one closure per revolution. The program debounces contact bounce, detects the rising edge, counts pulses, and calculates the speed over a fixed window.

```iecst
PROGRAM ReedPulseCounter
VAR
    xReedRaw      AT %IX0.3 : BOOL;   // Reed sensor, TRUE when contact is closed
    tonDebounce   : TON;
    rtPulse       : R_TRIG;
    ctrPulses     : CTU;
    tonWindow     : TON;
    xWindowDone   : BOOL;
    iPulseCount   : INT;
    rRpm          : REAL;
    iSnapshot     : INT;
END_VAR

// Ignore contact bounce shorter than 5 ms
tonDebounce(IN := xReedRaw, PT := T#5ms);

// One-scan pulse for each closure
rtPulse(CLK := tonDebounce.Q);

// Measure over 10-second windows
tonWindow(IN := NOT xWindowDone, PT := T#10s);
xWindowDone := tonWindow.Q;

ctrPulses(CU := rtPulse.Q, R := xWindowDone, PV := 32767);
iPulseCount := ctrPulses.CV;

// At the end of each window, calculate rpm from the count (one pulse per revolution)
IF xWindowDone THEN
    iSnapshot := iPulseCount;
    rRpm := INT_TO_REAL(iSnapshot) * 6.0;   // pulses per 10 s multiplied by 6 equals rpm
END_IF;
END_PROGRAM
```

**Output:** `rRpm` updates every 10 s from the pulse count in the window. The counter resets when the window ends, and the pulse seen in the same scan as the reset may be lost or carried into the next window, so the method has a resolution of one pulse per window. For higher accuracy or faster response, use a high-speed counter input and a shorter or period-based measurement. Make sure the 5 ms debounce is shorter than the shortest valid pulse.

#### Example 3: Analog Linear Hall Position With Fault Detection

A linear magnetic position sensor outputs 4 to 20 mA over a 0 to 100 mm stroke. The program scales the signal and checks for out-of-range values.

```iecst
PROGRAM MagneticPosition
VAR
    iRawCount     AT %IW0 : INT;      // Analog input count for 4-20 mA
    iCountMin     : INT := 6400;      // Count at 4 mA (module dependent)
    iCountMax     : INT := 32000;     // Count at 20 mA (module dependent)
    iFaultLow     : INT := 5920;      // About 3.7 mA
    iFaultHigh    : INT := 32640;     // About 20.4 mA
    rStrokeMm     : REAL := 100.0;    // Full stroke in mm
    rPositionMm   : REAL;
    xSignalFault  : BOOL;
END_VAR

xSignalFault := (iRawCount < iFaultLow) OR (iRawCount > iFaultHigh);

IF NOT xSignalFault THEN
    rPositionMm := (INT_TO_REAL(iRawCount - iCountMin)
                    / INT_TO_REAL(iCountMax - iCountMin)) * rStrokeMm;
END_IF;
END_PROGRAM
```

**Output:** `rPositionMm` holds the piston position in millimeters. A broken loop reads near 0 mA and drives `xSignalFault` TRUE. The count constants depend on the analog input module, so replace them with the figures from its datasheet, and confirm the sensor's calibrated span against the real magnet stroke.

---

### Troubleshooting

| Symptom | Possible cause | Corrective action |
| --- | --- | --- |
| No detection | Magnet missing, too weak, or too far, wrong magnet orientation, ferromagnetic barrel or bracket, wrong supply | Check the magnet, gap, polarity and barrel material, verify the supply voltage |
| Sensor always on | Stray magnet or ferromagnetic material nearby, welded reed contact, wiring short, wrong output mode | Remove interference, replace the sensor, check wiring and logic |
| Intermittent switching | Magnet near the switching boundary, vibration, loose cable, noise | Reposition the sensor toward the middle of the detection zone, secure the mounting, improve cabling |
| Reed contact stuck closed | Inrush or inductive load welded the contacts | Replace the sensor, add inrush limiting or a flyback diode, use the reed to pilot a relay |
| Reed contact fails to close after some time | Contact wear, contamination, or exceeded load rating | Replace and reduce the switched load |
| Sensor works on one side of the piston only | Unipolar Hall sensor with the wrong pole facing, or magnet polarity reversed | Use an omnipolar sensor or reorient the magnet |
| Missed pulses at high speed | Switching time, input filter, or scan time too slow | Use a faster sensor, shorter input filter, or a high-speed or interrupt input |
| False triggers when welding or near heavy current | Strong external field | Relocate the sensor, use weld-field-immune types, shield, and increase separation |
| Switching point drifts with temperature | Magnet strength or sensor sensitivity changes with temperature | Mount with margin, and use a magnet or sensor rated for the temperature range |
| Detection through stainless steel fails | Magnetic stainless grade or too thick a wall | Use a non-magnetic grade, thinner wall, or a stronger magnet |
| Analog reading nonlinear or noisy | Magnet field curve, misalignment, electrical noise | Calibrate on the real assembly, improve alignment and shielding |
| Wrong state at the PLC | PNP/NPN mismatch or reversed 2-wire polarity | Match polarity to the input module and follow the cable markings |

---

### Safety Considerations

- Standard magnetic and reed sensors are **not** safety devices. Do not use them as the sole means of guard-door monitoring, personnel protection, or emergency stop. For safety functions, use **coded magnetic safety switches** or other devices certified to the applicable standard (for example, IEC 60947-5-3 for non-contact proximity devices with defined fault behavior, and an appropriate Performance Level or SIL), connected to a safety relay or safety PLC with dual-channel evaluation.
- Plain magnetic door switches are simple to **defeat** with a spare magnet, so use coded types where defeat resistance is needed.
- **Strong magnets** can pinch fingers and erase or damage magnetic media, and they can **interfere with pacemakers and implanted medical devices**. Follow the magnet supplier's handling guidance and keep powerful magnets away from people with implants.
- In **explosive atmospheres**, use sensors with the appropriate hazardous-area certification, and use NAMUR sensors with certified isolating barriers where required.
- Do not switch loads beyond the reed contact's rated power, voltage, or current, because welded contacts can leave an output stuck on.
- Lock out and tag out machinery before replacing or adjusting sensors on moving equipment.

---

**Conclusion**

Magnetic and reed sensors provide non-contact detection through non-magnetic barriers, which makes them well suited to cylinder position sensing, door and level monitoring, speed measurement, and position feedback. Reed sensors are simple, require no supply for a basic contact, and have essentially zero leakage, but they are mechanical, limited by load and shock, and need protection against inrush and inductive loads. Hall-effect and magnetoresistive sensors are solid state, faster, more robust, and available in analog form, at the cost of requiring power. Reliable PLC integration depends on choosing a sensor suited to the magnet and gap, avoiding ferromagnetic and stray-field interference, matching output polarity to the input type, ensuring the PLC can see short pulses, and monitoring signals for faults in the program.

### Related Topics

**Related Topics**

- Inductive and capacitive proximity sensors
- Photoelectric sensors
- Ultrasonic and radar sensors
- Rotary encoders and linear position transducers
- Magnetostrictive position sensors
- Pneumatic cylinder position sensing and valve feedback
- Coded magnetic safety switches and safety relays
- Sinking and sourcing discrete input modules
- High-speed counter and interrupt inputs
- IO-Link sensor integration and parameterization
- Sensor wiring practices, shielding, and EMC