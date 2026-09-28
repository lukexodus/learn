## Infrared and Non-Contact Temperature Sensing

### Physical Principle: Blackbody Radiation

Non-contact infrared temperature sensing measures the thermal (infrared) electromagnetic radiation naturally emitted by any object above absolute zero, inferring the object's surface temperature from the intensity and spectral distribution of this emitted radiation, without requiring physical contact between the sensor and the target—a fundamental distinction from the contact-based thermocouple, RTD, and thermistor sensing covered previously.

$$M = \varepsilon \sigma T^4$$

Where $M$ is the radiant exitance (total power radiated per unit surface area), $\varepsilon$ is the target surface's emissivity (a dimensionless value between 0 and 1 characterizing how efficiently the surface radiates thermal energy compared to an ideal blackbody), $\sigma$ is the Stefan-Boltzmann constant, and $T$ is the target's absolute temperature.

**Key Points**

- This relationship (the Stefan-Boltzmann law) shows that radiated power increases with the fourth power of absolute temperature, meaning infrared sensors are inherently more sensitive (larger signal change per degree) at higher target temperatures than at lower ones.
- Emissivity $\varepsilon$ is a critical and often underappreciated error source: it varies substantially by surface material, finish (polished versus matte/oxidized), and even viewing angle, and an infrared sensor's temperature reading is only as accurate as the emissivity value assumed or configured for that specific target surface.
- A true blackbody has $\varepsilon = 1$ (theoretical maximum emitter); real-world surfaces have $\varepsilon < 1$, with shiny/reflective metals often exhibiting particularly low emissivity (sometimes below 0.1), making accurate non-contact temperature measurement of bare polished metal surfaces especially challenging without careful emissivity calibration or surface treatment (e.g., an applied high-emissivity coating or tape at the measurement point).

### Sensor Technologies

**Thermopile-Based Infrared Sensors**

A thermopile consists of multiple thermocouple junction pairs connected in series, arranged so that one set of junctions absorbs incoming infrared radiation (heating slightly above ambient) while the other set remains at ambient reference temperature, producing a cumulative Seebeck-effect voltage proportional to the temperature difference created by absorbed IR radiation.

**Key Points**

- Because the thermopile's output fundamentally depends on the temperature difference between its IR-absorbing junctions and its reference junctions (which are typically at the sensor's own internal ambient temperature), thermopile-based IR sensors require an internal ambient/reference temperature measurement (commonly via an integrated thermistor or similar device) analogous in concept to a thermocouple's cold-junction compensation, to convert the raw thermopile differential signal into an absolute target temperature.
- Widely used in single-point non-contact temperature sensing (e.g., handheld and fixed-mount infrared thermometers, and single-zone temperature sensing modules integrated into industrial and robotic equipment).

**Pyroelectric Infrared Sensors**

A pyroelectric material generates a transient electrical charge in response to a *change* in incident infrared radiation, rather than responding to a steady-state radiation level as a thermopile does.

**Key Points**

- Because pyroelectric sensors respond only to changing IR flux (not constant/static radiation levels), they are inherently suited to motion/presence detection (as in common passive infrared, PIR, motion sensors) rather than absolute temperature measurement, distinguishing their typical application from thermopile-based absolute-temperature IR sensing.
- A rotating or oscillating mechanical chopper is sometimes used in pyroelectric-based radiometric instruments specifically to convert a constant radiation signal into the changing signal the pyroelectric detector requires, enabling its use for quasi-static temperature/radiometric measurement despite its inherently change-sensitive detection principle.

**Focal Plane Array (Thermal Imaging) Sensors**

A 2D array of microbolometer or similar IR-sensitive detector elements, each independently measuring incident infrared radiation, producing a full thermal image (temperature map) across the sensor's field of view rather than a single-point measurement.

**Key Points**

- Microbolometer arrays (the dominant uncooled thermal imaging technology) measure incident IR radiation via a temperature-dependent resistance change in each pixel's absorbing element—conceptually similar to a miniaturized resistive temperature sensor (RTD/thermistor principle) at each pixel, rather than the thermoelectric (Seebeck) principle used in thermopile point sensors.
- Thermal imaging cameras provide spatially resolved temperature information across an entire scene, enabling detection of localized hot spots, temperature gradients, or specific object/region identification within a broader field of view—a capability fundamentally unavailable from single-point thermopile or pyroelectric sensors.

```mermaid
flowchart TD
    A[Target Surface Emits IR Radiation] --> B{Sensor Type}
    B -->|Single-point, steady-state| C[Thermopile Sensor]
    B -->|Motion/change detection| D[Pyroelectric Sensor]
    B -->|Full 2D thermal image| E[Microbolometer Focal Plane Array]
    C --> F[Internal Reference Temp Measurement]
    F --> G[Compensated Absolute Temperature Output]
    E --> H[Per-Pixel Temperature Map / Thermal Image]
```

### Field of View and Distance-to-Spot Ratio

**Key Points**

- Single-point infrared sensors have a defined field of view (typically conical), characterized by a distance-to-spot-size ratio (D:S ratio) specifying how the effective measurement spot diameter grows with increasing distance from the target; a narrower field of view (higher D:S ratio) permits accurate measurement of smaller or more distant targets, an important specification for correctly sizing the sensor to the actual target geometry and mounting distance in a given application.
- If the sensor's field of view is larger than the intended target (e.g., due to excessive mounting distance for the sensor's D:S ratio), the measurement will be contaminated by radiation from the surrounding background, producing an inaccurate blended reading rather than a true target-only temperature.

### Comparison to Contact-Based Temperature Sensing

**Key Points**

- Non-contact IR sensing enables temperature measurement of moving, rotating, hazardous, extremely hot, or physically inaccessible targets where contact-based sensors (thermocouples, RTDs, thermistors) cannot be practically or safely attached, a defining advantage in many industrial and robotic automation contexts.
- Measurement accuracy is generally more sensitive to installation and target-surface considerations (correct emissivity setting, field-of-view sizing, avoiding intervening obstructions or atmospheric absorption/interference along the optical path) than contact-based sensing, where the sensing element is in direct thermal equilibrium with the target.
- [Inference] Non-contact IR sensing is generally preferred specifically where physical contact is impractical or undesirable (moving parts, food-safe hygienic zones, extremely high temperatures beyond contact sensor limits, electrically live equipment), while contact-based sensing remains preferred where direct thermal contact is feasible and offers generally simpler, more predictable accuracy without the added emissivity and field-of-view considerations inherent to radiometric measurement.

### Application Context in Robotics & Automation

**Example**

An automated quality-inspection robotic cell uses a fixed-mount thermopile infrared sensor to monitor the surface temperature of parts immediately after an injection-molding process, verifying parts have cooled sufficiently before a robotic arm proceeds with downstream handling, without requiring physical contact with the still-warm, moving parts on the conveyor. In a separate application, a robotic inspection platform for electrical switchgear maintenance uses a thermal imaging camera to scan an entire electrical panel for localized hot spots indicating loose connections or overloaded components, leveraging the full 2D thermal map to identify and localize anomalies across the panel that a single-point sensor could not efficiently survey.

**Key Points**

- Standard applications: non-contact process temperature verification on moving or hard-to-access targets, predictive maintenance thermal scanning of electrical and mechanical equipment (detecting abnormal hot spots before failure), food safety and hygienic-zone temperature monitoring where contact sensors are impractical, and safety monitoring of hazardous, extremely hot, or electrically energized equipment.
- Correct emissivity configuration for the specific target material is a critical, application-specific setup step for accurate thermopile-based non-contact measurement, often requiring reference to published emissivity tables for common materials or empirical calibration against a known-temperature reference on the actual target surface.

**Related Topics**

- Thermocouple Principles and Cold-Junction Compensation
- Resistance Temperature Detectors (RTDs)
- Thermistors and Their Nonlinear Response
- Predictive Maintenance and Condition Monitoring
- Machine Vision and Thermal Imaging for Robotic Inspection
- PLC Analog Input Modules and Signal Conditioning