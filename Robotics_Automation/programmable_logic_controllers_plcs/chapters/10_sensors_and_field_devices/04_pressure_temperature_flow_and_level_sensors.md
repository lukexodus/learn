## Pressure, Temperature, Flow, and Level Sensors


### Overview

Process variable sensors form the primary feedback layer between physical plant conditions and PLC-based control systems. This chapter item covers the four most common process measurement categories in industrial automation: pressure, temperature, flow, and level. Each category includes multiple sensing technologies with distinct operating principles, signal characteristics, and PLC interfacing requirements.

---

## Pressure Sensors

### Operating Principles

**Strain gauge / piezoresistive:** A diaphragm deforms under applied pressure, straining a bonded or diffused resistive element (typically arranged as a Wheatstone bridge). The resulting differential voltage is proportional to pressure and is amplified/conditioned internally before output.

**Capacitive:** Pressure deflects a diaphragm that forms one plate of a capacitor; deflection changes capacitance, which is converted to a proportional electrical signal. Common in high-accuracy differential pressure transmitters.

**Piezoelectric:** Certain crystals generate a charge proportional to applied mechanical stress. Well-suited to dynamic pressure measurement (e.g., combustion pressure, pressure pulsations) but not suited to static/steady-state pressure since the charge decays over time.

### Types by Reference

- **Gauge pressure:** Measured relative to atmospheric pressure.
- **Absolute pressure:** Measured relative to a full vacuum reference.
- **Differential pressure (DP):** Measured as the difference between two pressure points; widely used for flow measurement via orifice plates and for level measurement via hydrostatic head.

### Output Signal Types

| Signal Type | Range | Notes |
| --- | --- | --- |
| 4–20 mA | Current loop | Industry standard; immune to voltage drop over long cable runs; 4 mA "live zero" allows wire-break detection |
| 0–10 VDC | Voltage | Susceptible to voltage drop/noise over distance |
| HART | Digital-over-analog | Superimposes digital data on 4–20 mA loop for diagnostics/configuration |
| Fieldbus (Profibus PA, Foundation Fieldbus) | Fully digital | Multi-variable, multi-drop wiring |

### PLC Analog Input Scaling

A 4–20 mA pressure transmitter with a range of 0–10 bar is scaled linearly in the PLC program:

$$P_{value} = \frac{(I_{raw} - I_{min})}{(I_{max} - I_{min})} \times (P_{max} - P_{min}) + P_{min}$$

Where $I_{raw}$ is the raw current reading, $I_{min}=4\text{mA}$, $I_{max}=20\text{mA}$, $P_{min}=0$, $P_{max}=10$.

**Example (structured text):**



```
Pressure_bar := (Raw_mA - 4.0) / (20.0 - 4.0) * (10.0 - 0.0) + 0.0;
```

Most PLC platforms provide a built-in `SCALE` or `NORM_X`/`SCALE_X` function block pair to perform this normalization and scaling in two steps rather than a single manual formula, which improves readability and reduces the chance of sign or range errors.

---

## Temperature Sensors

### Thermocouples

Thermocouples exploit the Seebeck effect: two dissimilar metal wires joined at a junction produce a voltage proportional to the temperature difference between that junction and a reference junction.

| Type | Materials | Typical Range | Notes |
| --- | --- | --- | --- |
| J | Iron/Constantan | -40 to 750°C | Common, lower cost, oxidizes above range |
| K | Chromel/Alumel | -200 to 1250°C | Most widely used general-purpose type |
| T | Copper/Constantan | -200 to 350°C | Good accuracy at low/cryogenic temperatures |
| E | Chromel/Constantan | -200 to 900°C | Highest output per degree among common types |

Thermocouples require **cold junction compensation (CJC)** — either hardware-based (a temperature-sensing reference at the input terminal) or software-based — since the measured voltage represents a temperature *difference*, not an absolute value.

### RTDs (Resistance Temperature Detectors)

An RTD (commonly platinum, e.g., **Pt100** or **Pt1000**) exhibits a predictable, near-linear increase in electrical resistance with temperature. RTDs are generally more accurate and stable than thermocouples but have a slower response time and higher cost.

Wiring configurations directly affect accuracy:

- **2-wire:** Simplest, but lead wire resistance adds directly to the measurement error — suitable only for short runs or low-accuracy needs.
- **3-wire:** Compensates for lead resistance by assuming both lead wires have equal resistance; the dominant industrial standard.
- **4-wire:** Fully compensates for lead resistance using a separate sense pair (Kelvin connection); highest accuracy, used in calibration-grade applications.

```mermaid
flowchart TD
    A[RTD Sensing Element] -->|2-wire| B[Lead resistance uncompensated]
    A -->|3-wire| C[Lead resistance compensated via bridge assumption]
    A -->|4-wire| D[Lead resistance fully cancelled - Kelvin connection]
```

### Thermistors

Semiconductor-based resistive elements with a strong, nonlinear resistance-temperature relationship. NTC (Negative Temperature Coefficient) types are common, offering high sensitivity over a narrow range, often used in HVAC and lower-precision applications.

### PLC Interfacing

Dedicated thermocouple/RTD input modules perform linearization and CJC internally, presenting an already-scaled engineering-unit value (or a raw count requiring only a simple scale) to the PLC program. [Inference] Where a generic analog input module is used instead of a dedicated RTD/TC module, the linearization curve must typically be implemented in the PLC program itself, since generic analog modules generally assume a linear voltage/current-to-value relationship.

---

## Flow Sensors

### Differential Pressure Flow (Orifice Plate, Venturi)

Based on the Bernoulli principle: forcing fluid through a restriction creates a pressure drop related to flow rate by:

$$Q = k\sqrt{\Delta P}$$

Where $Q$ is volumetric flow, $\Delta P$ is the measured differential pressure, and $k$ is a constant depending on pipe geometry and fluid properties. Because the relationship is a square root, the DP transmitter's linear 4–20 mA output must be square-root extracted in the PLC or transmitter to yield a linear flow signal — many DP transmitters offer this extraction internally as a configurable option.

### Magnetic Flowmeters (Magmeters)

Apply Faraday's law of electromagnetic induction: a conductive fluid moving through a magnetic field generates a voltage proportional to its velocity. Requires electrically conductive fluid (unsuitable for hydrocarbons, deionized water, or gases) and produces no obstruction to flow, resulting in minimal pressure loss.

### Vortex Flowmeters

Exploit the Kármán vortex street effect: a bluff body placed in the flow path sheds vortices at a frequency proportional to flow velocity. A piezoelectric or capacitive sensor detects the vortex shedding frequency, which the transmitter converts to a flow rate.

### Turbine Flowmeters

A rotor spins at a speed proportional to fluid velocity; a pickup coil detects blade passage, producing a pulse train whose frequency is proportional to flow rate. PLCs typically read this via a high-speed counter input to compute rate and totalized volume.

### Coriolis Flowmeters

Measure mass flow directly (not volumetric) by detecting the phase shift/twist induced in a vibrating tube by the Coriolis force of the moving fluid mass. Considered a high-accuracy standard for custody transfer and batching applications; also inherently provides density and, derived from that, concentration measurements.

### PLC Pulse/Frequency Input Handling



```
// Pseudocode: totalizing pulses from a turbine flowmeter
IF Rising_Edge(FlowPulse_Input) THEN
    PulseCount := PulseCount + 1;
END_IF;

TotalVolume_L := PulseCount * K_Factor;   // K_Factor in liters/pulse from meter calibration sheet
```

---

## Level Sensors

### Hydrostatic (Pressure-Based)

Measures the pressure exerted by a column of liquid at the tank bottom, related to level by:

$$h = \frac{P}{\rho g}$$

Where $h$ is liquid height, $P$ is measured pressure, $\rho$ is fluid density, and $g$ is gravitational acceleration. Sensitive to changes in fluid density (e.g., temperature-driven density shifts, or concentration changes in process fluids).

### Capacitive Level Sensors

A probe inserted into the vessel forms one plate of a capacitor with the vessel wall (or a reference plate) as the other; the dielectric constant difference between air and the process fluid changes measured capacitance as level rises or falls.

### Ultrasonic Level Sensors

A transducer emits an ultrasonic pulse toward the liquid surface and measures the time-of-flight of the echo:

$$d = \frac{v \times t}{2}$$

Where $d$ is distance to the surface, $v$ is the speed of sound in the medium (temperature-dependent, often internally compensated), and $t$ is round-trip travel time. Non-contact, but subject to interference from foam, turbulence, and vapor.

### Radar (Guided Wave and Non-Contact)

- **Non-contact radar:** Emits microwave pulses toward the surface, measuring time-of-flight similarly to ultrasonic but largely unaffected by vapor, temperature, and pressure variation — suited to challenging process conditions.
- **Guided wave radar (GWR):** A pulse travels down a physical probe (cable or rod) into the vessel; a portion reflects at the liquid surface due to the dielectric discontinuity. More tolerant of turbulence and foam than non-contact radar but requires physical probe insertion.

### Point-Level Switches (Discrete)

Rather than continuous measurement, these detect presence/absence at a fixed point:

- **Float switches:** A magnetic float rises/falls with liquid level, actuating a reed switch at a set point.
- **Vibrating fork (tuning fork):** A fork element is driven at its resonant frequency; immersion in liquid dampens the vibration, which the electronics detect as a level condition. Commonly used for high/low/dry-run protection.
- **Capacitive point level switches:** Detect the dielectric change at a fixed probe location.

```mermaid
flowchart LR
    A[Tank Level Rises] --> B{Vibrating Fork Immersed?}
    B -->|Yes: vibration damped| C[Switch Output: Wet State]
    B -->|No: fork vibrates freely| D[Switch Output: Dry State]
    C --> E[PLC Discrete Input: High Level / Pump Interlock]
    D --> F[PLC Discrete Input: Low Level / Pump Protection]
```

---

## Signal Integration Summary

| Variable | Continuous Sensing | Point/Discrete Sensing | Typical PLC Interface |
| --- | --- | --- | --- |
| Pressure | Strain gauge, capacitive, piezoelectric | Pressure switch (mechanical/electronic setpoint) | 4–20 mA analog input |
| Temperature | Thermocouple, RTD, thermistor | Thermostat/bimetallic switch | Dedicated TC/RTD module or mV/resistance input |
| Flow | DP, magnetic, vortex, turbine, Coriolis | Paddle/flow switch | 4–20 mA, pulse/frequency, or fieldbus |
| Level | Hydrostatic, capacitive, ultrasonic, radar | Float switch, vibrating fork | 4–20 mA analog input or discrete input |

### Common Wiring and Noise Considerations

- **4–20 mA current loops** are preferred over voltage signals for long cable runs because current is unaffected by cable resistance-induced voltage drop, and the technique inherently supports live-zero fault detection (a reading below ~3.8 mA typically indicates a wiring fault rather than a true process value of zero).
- **Shielded, twisted-pair cabling** grounded at a single point is standard practice to reduce electromagnetic interference, particularly important near VFDs (variable frequency drives) and contactors.
- [Inference] Analog input modules and cable routing should generally be physically separated from high-voltage/high-current power wiring in the same enclosure, as proximity to switching power circuits is a common source of induced noise on low-level analog signals, though the specific separation distance needed depends on the enclosure design and applicable electrical code.

**Related Topics:**

- Analog Signal Scaling and Function Blocks (SCALE, NORM_X)
- HART Protocol and Smart Transmitter Configuration
- High-Speed Counter Modules for Pulse/Frequency Inputs
- Fieldbus Integration (Profibus PA, Foundation Fieldbus, HART Multidrop)
- Process Control Loop Tuning (PID) Using Sensor Feedback
- Sensor Calibration and Traceability Practices