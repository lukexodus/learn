## Capacitive and Inductive Displacement Sensors


### Definition and Conceptual Basis

Capacitive and inductive displacement sensors are non-contact position/proximity transducers that infer displacement from changes in electrical capacitance or inductance, respectively, caused by the physical movement of a target object relative to the sensor. Both technologies avoid the mechanical wiper contact of potentiometric sensors (Potentiometric Position Sensors) and the AC transformer-coupling mechanism of LVDT/RVDT sensors, instead relying directly on the fundamental field-based physics of capacitance (electric field) or inductance (magnetic field) as a function of geometric separation or material proximity.

### Capacitive Displacement Sensing Principle

**Key Points**

- A capacitive displacement sensor typically consists of a sensing electrode and relies on the parallel-plate capacitance relationship:

$$C = \frac{\varepsilon_r \varepsilon_0 A}{d}$$

where $\varepsilon_r$ is the relative permittivity of the material between the electrodes, $\varepsilon_0$ is the permittivity of free space, $A$ is the overlapping electrode area, and $d$ is the separation distance — displacement sensing exploits the dependence of $C$ on whichever of these variables changes with the motion being measured.

- **Gap-sensing mode:** the target (which may be the sensor's second "plate," if conductive, or simply an object whose approach changes the effective permittivity/field) moves toward or away from the fixed sensing electrode, changing the effective gap $d$ and thus $C$ — used for very fine, high-resolution displacement/proximity measurement over a typically short range (often sub-millimeter to a few millimeters full-scale).
- **Area-overlap mode:** the target slides laterally, changing the overlapping electrode area $A$ while the gap $d$ remains constant — provides a more linear response over a longer travel range than gap-sensing mode, at generally lower sensitivity per unit displacement.
- The sensor's raw capacitance change is converted to a usable electrical signal via an oscillator whose frequency shifts with capacitance (a capacitance-to-frequency approach) or via a capacitance bridge/AC excitation circuit analogous in concept to the resistive Wheatstone bridge covered under Wheatstone Bridge Circuits for Resistive Sensors, but using a capacitive rather than resistive bridge arrangement.

### Capacitive Sensing Modes Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400">
<text x="400" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Capacitive Displacement Sensing Modes (svg_diagram)</text>

<text x="200" y="65" font-size="14" text-anchor="middle" fill="#333" font-weight="bold">Gap-Sensing Mode</text>

<rect x="120" y="100" width="160" height="20" fill="`#eaf3ff`" stroke="`#3a7bd5`" stroke-width="2" />

<text x="200" y="95" font-size="11" text-anchor="middle" fill="`#1a4d8f`">Fixed electrode</text>

<rect x="120" y="180" width="160" height="20" fill="`#fff3e0`" stroke="`#d58a3a`" stroke-width="2" />

<text x="200" y="210" font-size="11" text-anchor="middle" fill="`#8f4d1a`">Moving target (d varies)</text>

<line x1="200" y1="120" x2="200" y2="180" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="3,2" />

<text x="220" y="150" font-size="11" fill="`#c0392b`">d</text>

<text x="600" y="65" font-size="14" text-anchor="middle" fill="#333" font-weight="bold">Area-Overlap Mode</text>

<rect x="520" y="140" width="160" height="30" fill="`#eaf3ff`" stroke="`#3a7bd5`" stroke-width="2" />

<text x="600" y="130" font-size="11" text-anchor="middle" fill="`#1a4d8f`">Fixed electrode</text>

<rect x="560" y="170" width="160" height="30" fill="`#fff3e0`" stroke="`#d58a3a`" stroke-width="2" opacity="0.7" />

<text x="640" y="220" font-size="11" text-anchor="middle" fill="`#8f4d1a`">Sliding target (A varies)</text>

<line x1="680" y1="140" x2="680" y2="200" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="3,2" />

<text x="700" y="170" font-size="11" fill="`#c0392b`">overlap</text>

<text x="400" y="350" font-size="12" text-anchor="middle" fill="#555">Gap mode: high sensitivity, short range, non-linear (1/d relationship)</text>

<text x="400" y="370" font-size="12" text-anchor="middle" fill="#555">Area mode: lower sensitivity, longer range, linear response</text>

</svg>

### Inductive Displacement Sensing Principle

**Key Points**

- An inductive displacement sensor typically uses a coil excited with an AC signal, generating an alternating magnetic field; when a conductive (typically metallic) target approaches the coil, **eddy currents** are induced in the target's surface, which in turn generate an opposing magnetic field that alters the coil's effective inductance and/or its AC resistance (loss), detectable as a shift in the coil's impedance.
- Unlike capacitive sensing, inductive sensing responds specifically to conductive (typically metallic) targets, since the eddy-current mechanism requires a conductive material in which currents can be induced — inductive sensors are effectively blind to non-conductive targets (plastic, wood, most liquids), a key distinguishing characteristic relative to capacitive sensors, which can respond to a broader range of target materials (conductive or dielectric) via their effect on the electric field.
- The proximity/displacement measurement is derived from the resulting change in coil impedance (inductance and/or resistance), typically detected via an oscillator circuit (whose frequency or amplitude shifts as the coil impedance changes) or an impedance bridge arrangement analogous in principle to the capacitive bridge approach.

### Eddy Current Displacement Sensor Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<text x="350" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Eddy Current Inductive Displacement Sensing (svg_diagram)</text>
<circle cx="250" cy="200" r="60" fill="none" stroke="#3a7bd5" stroke-width="3" />
<circle cx="250" cy="200" r="45" fill="none" stroke="#3a7bd5" stroke-width="2" />
<circle cx="250" cy="200" r="30" fill="none" stroke="#3a7bd5" stroke-width="2" />
<text x="250" y="290" font-size="12" text-anchor="middle" fill="#1a4d8f">Excitation Coil (AC)</text>
<path d="M 300 170 Q 340 180 350 200" stroke="#c0392b" stroke-width="1.5" fill="none" />
<path d="M 300 230 Q 340 220 350 200" stroke="#c0392b" stroke-width="1.5" fill="none" />
<text x="330" y="150" font-size="11" fill="#c0392b">AC field</text>
<rect x="450" y="150" width="120" height="100" fill="#d0d0d0" stroke="#555" stroke-width="2" />
<text x="510" y="205" font-size="12" text-anchor="middle" fill="#333">Conductive</text>
<text x="510" y="220" font-size="12" text-anchor="middle" fill="#333">Target</text>
<circle cx="490" cy="180" r="8" fill="none" stroke="#1a6b3a" stroke-width="1.5" />
<circle cx="490" cy="220" r="8" fill="none" stroke="#1a6b3a" stroke-width="1.5" />
<text x="510" y="290" font-size="11" fill="#1a6b3a">Induced eddy currents</text>
<line x1="310" y1="200" x2="450" y2="200" stroke="#333" stroke-width="1" stroke-dasharray="3,2" />
<text x="380" y="195" font-size="11" fill="#333">gap</text>

<text x="350" y="340" font-size="12" text-anchor="middle" fill="#555">Eddy currents oppose the coil's field, changing its effective</text>

<text x="350" y="358" font-size="12" text-anchor="middle" fill="#555">inductance/impedance as a function of target proximity</text>

</svg>

### Comparison of Capacitive and Inductive Sensing

**Key Points**

- **Target material dependence:** capacitive sensors respond to essentially any material with a permittivity different from air (conductive or dielectric — metals, plastics, liquids, and even the human body), while inductive sensors respond specifically and only to electrically conductive materials (predominantly metals), directly determining which technology suits a given application's target material.
- **Environmental robustness:** capacitive sensors are more susceptible to interference from environmental contamination (moisture, dust, oil films) that alters the effective permittivity in the sensing gap in an uncontrolled way, while inductive sensors are comparatively immune to non-conductive contamination (dust, non-conductive liquids, oil) since these do not support eddy currents and thus do not significantly affect the sensor's magnetic-field-based measurement.
- **Typical range and resolution:** both technologies typically offer very fine resolution (sub-micrometer achievable in precision capacitive sensors) over comparatively short overall ranges (typically millimeters to low tens of millimeters), distinguishing them from longer-range technologies (LVDTs, magnetostrictive sensors) that trade some resolution for greater travel range.

**Selection Comparison Table**

| Characteristic | Capacitive | Inductive (Eddy Current) |
| --- | --- | --- |
| Target material | Conductive or dielectric | Conductive (metallic) only |
| Sensitivity to contamination (dust/oil) | Higher (affects permittivity) | Lower (does not affect eddy currents) |
| Typical range | Sub-mm to few mm | Sub-mm to tens of mm |
| Typical resolution | Very high (sub-µm achievable) | High |
| Common application | Precision non-metallic/general target sensing, semiconductor metrology | Metal target proximity/displacement, industrial machinery |

### Example: Capacitive Sensor in Precision Metrology

A capacitive displacement sensor is used to measure the flatness/vibration of a spinning disk (e.g., in semiconductor wafer inspection or precision machine-tool spindle runout measurement) without physical contact that would otherwise disturb the measurement or wear the sensor. Operating in gap-sensing mode with a nominal 0.5 mm gap and a sensitivity of 10 V/mm:

$$\Delta V = S \cdot \Delta d = 10\,\text{V/mm} \times 0.002\,\text{mm} = 0.02\,\text{V} = 20\,\text{mV}$$

for a 2 µm (0.002 mm) runout displacement — illustrating the very fine resolution achievable, since detecting a 20 mV signal is straightforward with standard signal conditioning, in contrast to the much larger mechanical displacement that would be needed to produce a comparably detectable signal from many other sensing technologies.

### Signal Conditioning Chain (Common to Both Technologies)

```mermaid
flowchart LR
    A[Sensing Element<br/>Capacitive or Inductive Coil] --> B[AC Excitation Oscillator]
    B --> C[Impedance/Frequency-Shift<br/>Detection Circuit]
    C --> D[Demodulation]
    D --> E[Low-Pass Filter]
    E --> F[DC Output ∝ Displacement]
```

### Practical Design Considerations

**Key Points**

- **Temperature sensitivity:** both technologies can exhibit measurable sensitivity to temperature (affecting the dielectric constant in capacitive sensing, and the target/coil resistivity in inductive sensing), and precision applications often incorporate temperature compensation (either via a matched reference sensor or characterized temperature-correction curves) to maintain accuracy over the operating temperature range.
- **Target size and shape requirements:** both sensing modes assume the target is sufficiently large relative to the sensing element and gap distance to be treated as an effectively infinite plane for calibration purposes; targets smaller than the sensor's effective sensing area, or with significant curvature, introduce calibration deviations that must be characterized for the specific target geometry in use.
- **Standoff/mounting considerations:** because both sensing mechanisms are inherently gap- or proximity-dependent, precise, stable, and vibration-resistant mounting of the sensor relative to its intended nominal target position is essential to maintaining calibration, since any unintended relative motion between the sensor body and its reference frame directly appears as a false displacement reading.
- [Inference] In practice, the choice between capacitive and inductive sensing for a given non-contact displacement application is very often decided primarily by target material (conductive metal target strongly favors inductive; non-metallic or mixed-material target favors capacitive) rather than by resolution or range alone, since both technologies offer broadly comparable fine-resolution, short-range performance when their respective target-material requirements are satisfied — this describes common sensor-selection practice rather than a fixed rule, as other factors (cost, standard product availability, environmental contamination profile) also influence the final choice.

**Related Topics**

- Eddy current testing for non-destructive material inspection (related inductive-sensing application)
- Capacitive proximity switches as a related, lower-precision application of the same principle
- LVDT/RVDT as an alternative contactless displacement technology with longer range
- Signal conditioning for AC-excited sensors: demodulation and phase-sensitive detection
- Temperature compensation techniques for precision displacement sensors
- Semiconductor wafer metrology and precision machine-tool spindle monitoring applications