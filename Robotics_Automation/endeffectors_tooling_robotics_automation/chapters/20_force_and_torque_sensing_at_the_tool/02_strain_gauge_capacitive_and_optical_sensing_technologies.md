## Strain Gauge, Capacitive, and Optical Sensing Technologies


Strain gauge, capacitive, and optical sensing are the three dominant transduction technologies used to convert the small elastic deformation of a force/torque sensor body into an electrical signal. Each technology measures a different physical quantity (resistance change, capacitance change, or light modulation), and each leads to different trade-offs in sensitivity, stiffness, drift, noise immunity, size, cost, and robustness in a robotic end-effector.

### Purpose and Context

A force/torque sensor at the tool is fundamentally a **stiff elastic structure plus a displacement or strain transducer**. The load produces a small deformation in the structure, and the transducer converts that deformation into a signal. The transducer choice determines much of the sensor's character:

- How small a load change can be resolved (resolution)
- How stiff the structure must be for a given signal (stiffness versus sensitivity)
- How the reading drifts with temperature and time
- How sensitive the sensor is to electromagnetic interference, contamination, and mounting stress
- Physical size, mass, and cost

**Key Points**

- All three technologies share one architecture: **load → elastic deformation → transducer → conditioning → ADC → calibration matrix**.
- Strain gauges sense **surface strain** at points of high stress. Capacitive and optical methods typically sense **relative displacement** between two structural parts.
- No technology is universally best. The choice follows from range, resolution, bandwidth, environment, and cost.

### Common Sensing Architecture

```mermaid
flowchart LR
    A[Applied Load] --> B[Elastic Flexure]
    B --> C{Transduction Principle}
    C --> D[Strain Gauge: resistance change]
    C --> E[Capacitive: gap or overlap change]
    C --> F[Optical: intensity, position, or phase change]
    D --> G[Bridge Excitation and Amplifier]
    E --> H[Capacitance-to-Voltage or Digital Converter]
    F --> I[Photodetector and Transimpedance Amplifier]
    G --> J[ADC]
    H --> J
    I --> J
    J --> K[Calibration Matrix and Compensation]
    K --> L[Six-Axis Wrench Output]
```

The flexure converts load to deformation according to its stiffness:

$$x = \frac{F}{k}, \qquad \varepsilon \propto \frac{F}{E\,A}\ \text{or}\ \frac{M y}{E I}$$

where $x$ is displacement, $k$ is structural stiffness, $\varepsilon$ is strain, $E$ is Young's modulus, $A$ is cross-sectional area, $M$ is bending moment, $y$ is the distance from the neutral axis, and $I$ is the second moment of area. Strain gauges respond to $\varepsilon$; capacitive and optical sensors usually respond to $x$.

### Strain Gauge Sensing

#### Operating Principle

A strain gauge is a conductor or semiconductor whose electrical resistance changes when it is stretched or compressed. The relative resistance change is proportional to strain:

$$\frac{\Delta R}{R} = GF \cdot \varepsilon$$

where $GF$ is the gauge factor. For a metallic conductor, resistance is:

$$R = \rho\frac{L}{A}$$

and the gauge factor arises from geometry change (length increase and cross-section decrease) plus, for semiconductors, a strong piezoresistive change in resistivity $\rho$.

#### Gauge Types

| Type | Gauge Factor (typical) | Strengths | Limitations |
| --- | --- | --- | --- |
| Metallic foil | About 2 | Stable, low noise, low temperature sensitivity, well understood | Small signal, requires careful amplification |
| Semiconductor (silicon piezoresistive) | Roughly 50 to 150 or higher (varies with doping) | High signal, allows very stiff structures, compact | Strong temperature dependence, nonlinearity, more fragile |
| Thin-film (sputtered) | About 2 (metallic), varies | Excellent long-term stability, good for miniaturization | Higher manufacturing cost |
| MEMS silicon strain elements | High | Very small, batch-fabricated | Limited overload tolerance, needs careful packaging |

Gauge factors vary by material and manufacturer, so the values above are orientation only [verify against datasheets].

#### The Wheatstone Bridge

Gauges are connected in a Wheatstone bridge to convert small resistance changes to a voltage and to cancel common-mode effects such as temperature.

For a bridge with excitation $V_{ex}$ and four resistors $R_1$ to $R_4$, the output is:

$$V_{out} = V_{ex}\left(\frac{R_3}{R_3+R_4} - \frac{R_2}{R_1+R_2}\right)$$

Common configurations and their ideal output for equal-magnitude resistance changes:

| Configuration | Active Gauges | Output (small strain) |
| --- | --- | --- |
| Quarter bridge | 1 | $\frac{V_{out}}{V_{ex}} = \frac{GF\,\varepsilon}{4}$ |
| Half bridge | 2 | $\frac{V_{out}}{V_{ex}} = \frac{GF\,\varepsilon}{2}$ (bending, opposite-sign strains) |
| Full bridge | 4 | $\frac{V_{out}}{V_{ex}} = GF\,\varepsilon$ |

Full bridges give the highest signal, best linearity, and the best rejection of temperature and unwanted load components, so six-axis sensors typically use multiple full or half bridges arranged on different beams so that each bridge responds mainly to one load component.

**Example: Bridge Output Magnitude**

A metallic foil full bridge with $GF = 2$ operates at $\varepsilon = 500\ \mu\varepsilon$ ($500\times10^{-6}$) with $V_{ex} = 5$ V.

$$V_{out} = V_{ex}\cdot GF\cdot\varepsilon = 5 \times 2 \times 500\times10^{-6} = 5\ \text{mV}$$

**Output:** The signal is 5 mV, equivalent to 1 mV/V at this strain. This is small, so low-noise instrumentation amplification (gain of hundreds) and careful shielding are required before the ADC.

#### Signal Conditioning

- **Excitation**: a stable DC or AC voltage. AC (carrier) excitation with synchronous demodulation reduces low-frequency noise and thermoelectric offsets.
- **Instrumentation amplifier**: high common-mode rejection, low offset drift, gain sized so that full-scale strain uses most of the ADC range.
- **Filtering**: analog anti-aliasing filter before the ADC, then digital filtering.
- **Bridge balancing and zero offset**: initial bridge imbalance is removed by hardware trimming or by software bias subtraction.
- **Lead-wire compensation**: for remote gauges, three- or four-wire connections cancel lead resistance effects.

#### Temperature Effects and Compensation

Temperature changes cause three main errors:

1. **Apparent strain** from the difference in thermal expansion between gauge and structure, and resistance change with temperature
2. **Gauge factor drift** with temperature
3. **Modulus change** of the flexure material with temperature

Mitigation:

- Use **self-temperature-compensated gauges** matched to the flexure material
- Use **full-bridge layouts** so that thermal effects appear equally in all arms and cancel
- Add **dummy gauges** or on-board temperature sensors with software correction
- Allow **warm-up** to reach thermal equilibrium

Semiconductor gauges need stronger compensation because their temperature coefficients are much larger [Inference: magnitude depends on doping and device design].

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Mature, well-characterized technology | Small signal requires precision amplification |
| Good linearity and low hysteresis with foil gauges on quality flexures | Bonding quality affects creep and long-term stability |
| Wide range of ranges and sizes | Strain limits (structure must be strained enough for signal), so stiffness and sensitivity trade off |
| Robust in industrial environments with proper shielding | Fatigue life of the gauge grid and bond under cyclic loading |
| Static and dynamic measurement | Susceptible to EMI on analog lines if not shielded |
| Broad supplier base | Overload can permanently shift zero or damage gauges |

### Capacitive Sensing

#### Operating Principle

Capacitive sensors measure a change in capacitance caused by structural deflection. For a parallel-plate capacitor:

$$C = \frac{\varepsilon_0\,\varepsilon_r\,A_p}{g}$$

where $\varepsilon_0$ is the vacuum permittivity, $\varepsilon_r$ is the relative permittivity of the medium, $A_p$ is the overlapping plate area, and $g$ is the gap. Deflection modifies either $g$ (gap-varying) or $A_p$ (area-varying).

#### Gap-Varying Sensitivity

For small displacement $\Delta g$ of the gap:

$$\frac{\Delta C}{C_0} \approx -\frac{\Delta g}{g_0} + \left(\frac{\Delta g}{g_0}\right)^2 - \dots$$

The response is inherently nonlinear for a single capacitor, and sensitivity increases as the gap shrinks:

$$\frac{dC}{dg} = -\frac{\varepsilon_0\varepsilon_r A_p}{g^2}$$

This is why capacitive sensors can achieve very high sensitivity with small gaps, but also why they need small, stable, well-controlled gaps.

#### Differential Configuration

Using two capacitors that change in opposite directions (one gap grows while the other shrinks) improves linearity and rejects common-mode effects:

$$C_1 = \frac{\varepsilon A_p}{g_0 - x}, \qquad C_2 = \frac{\varepsilon A_p}{g_0 + x}$$



$$\frac{C_1 - C_2}{C_1 + C_2} = \frac{x}{g_0}$$

The ratio is **exactly linear in displacement** for an ideal parallel-plate differential pair, which is a major reason commercial capacitive sensors use differential arrangements. Common-mode effects such as permittivity change with temperature or humidity, and stray capacitance that affects both halves equally, are partially rejected by the ratio.

**Example: Capacitive Sensitivity**

A parallel-plate differential pair has plate area $A_p = 50\ \text{mm}^2$, nominal gap $g_0 = 0.2$ mm, and air dielectric ($\varepsilon_r \approx 1$), $\varepsilon_0 = 8.854\times10^{-12}$ F/m.

$$C_0 = \frac{8.854\times10^{-12} \times 50\times10^{-6}}{0.2\times10^{-3}} = 2.21\times10^{-12}\ \text{F} \approx 2.2\ \text{pF}$$

For a displacement of 1 µm:

$$\frac{\Delta C}{C_0} \approx \frac{1\times10^{-6}}{0.2\times10^{-3}} = 0.5\%$$

so $\Delta C \approx 0.011$ pF (11 fF).

**Output:** The nominal capacitance is only about 2 pF, and a 1 µm deflection changes it by roughly 11 fF. Measuring this reliably requires low-noise electronics and strict control of stray capacitance, which is why capacitive sensors integrate the front-end electronics close to the plates.

#### Electronics and Readout

- **Capacitance-to-voltage conversion** using an AC excitation and a charge amplifier or synchronous demodulator
- **Capacitance-to-digital converters (CDC)**, often integrated circuits with fF-level resolution
- **Guarding and shielding** of the electrodes and traces to reduce parasitic capacitance and pick-up
- **Ratiometric measurement** to cancel gain and excitation variation

#### Environmental Sensitivities

- **Dielectric changes**: humidity, contamination (oil, coolant, dust) entering the gap changes $\varepsilon_r$
- **Stray and parasitic capacitance**: cable movement and nearby conductors alter measurement, so front-end electronics are placed near the electrodes
- **Temperature**: thermal expansion changes gaps and areas, and the dielectric constant varies
- **EMI**: high-impedance nodes are susceptible, so guarding is essential

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| High sensitivity and low noise potential | Small capacitance values make electronics critical |
| Low temperature drift in well-designed differential systems | Sensitive to contamination and humidity in the gap |
| Low hysteresis (no bonded gauge) | Nonlinearity in single-ended gap-varying designs |
| Compact and thin form factors possible | Needs precise mechanical gap control and assembly |
| Good stability over time | Needs protection against overload that closes the gap |
| Lower structural strain is acceptable, since it senses displacement | Sealing needed for harsh environments |

### Optical Sensing

#### Operating Principles

Optical force/torque sensors convert deflection into a change in light. Several mechanisms are used:

| Mechanism | How It Works | Notes |
| --- | --- | --- |
| **Intensity modulation (photo-interrupter or shutter)** | A moving shutter or slit blocks or passes light between an emitter and detector | Simple and low cost, sensitive to source intensity variation |
| **Reflective intensity** | Distance to a reflective surface changes the reflected light collected by a detector | Nonlinear response, depends on surface reflectivity |
| **Position-sensitive detection (PSD or quadrant photodiode)** | Light spot position on a detector shifts with deflection | Good resolution, multi-axis capability |
| **Fiber Bragg grating (FBG)** | Strain shifts the reflected wavelength of a grating in an optical fiber | Immune to EMI, multiplexable, needs an interrogator |
| **Interferometric (Fabry-Perot)** | Optical path length change produces interference fringes | Very high resolution, more complex and costly |
| **Optical encoding / vision-based** | A camera or sensor tracks marker or pattern displacement | Can provide high resolution, depends on processing and lighting |

#### Reflective Intensity Model

For a simple reflective sensor, the detected photocurrent depends nonlinearly on distance $d$. Over a limited working range, a locally linear approximation is often used:

$$I_{pd}(d) \approx I_0 + S\,(d - d_0)$$

where $S$ is the local slope (sensitivity). Beyond the linear range, the response peaks and then falls, so the working region is chosen on one side of the peak.

#### Fiber Bragg Grating Sensing

The Bragg wavelength of an FBG is:

$$\lambda_B = 2\,n_{eff}\,\Lambda$$

where $n_{eff}$ is the effective refractive index of the fiber core and $\Lambda$ is the grating period. Strain and temperature both shift the wavelength:

$$\frac{\Delta\lambda_B}{\lambda_B} = (1 - p_e)\,\varepsilon + (\alpha + \xi)\,\Delta T$$

where $p_e$ is the effective photo-elastic coefficient, $\alpha$ is the thermal expansion coefficient, and $\xi$ is the thermo-optic coefficient. Because temperature also shifts the wavelength, a temperature-reference grating or compensation scheme is used to separate the two effects.

**Example: FBG Strain Sensitivity**

For a silica FBG at $\lambda_B = 1550$ nm with $p_e \approx 0.22$ (typical value for silica) and strain $\varepsilon = 100\ \mu\varepsilon$:

$$\Delta\lambda_B = 1550\ \text{nm} \times (1 - 0.22) \times 100\times10^{-6} \approx 0.12\ \text{nm}$$

**Output:** About 0.12 nm wavelength shift for 100 µε, or roughly 1.2 pm per µε. An FBG interrogator with picometer-level resolution is needed to resolve small load changes.

#### Position-Sensitive Detection

For a quadrant photodiode receiving a light spot, the normalized position signal along one axis is:

$$x_n = \frac{(I_A + I_B) - (I_C + I_D)}{I_A + I_B + I_C + I_D}$$

where $I_A$ to $I_D$ are the four segment photocurrents. Normalizing by the sum makes the measurement largely independent of overall light intensity, which compensates for source aging and reflectivity changes.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Immune to electromagnetic interference (especially fiber-based) | Light source aging and intensity drift (reduced by ratiometric methods) |
| Low crosstalk between signal channels | Alignment stability of optical components is critical |
| Electrically passive sensing element (FBG) allows use in electrically noisy or hazardous environments | Contamination on optical surfaces affects the signal |
| Can achieve high resolution | Interrogators and optics can be costly |
| Multiplexing many sensing points on one fiber (FBG) | Fibers are fragile and need protected routing, especially on moving robot arms |
| Suits MRI-compatible or high-EMI environments | Temperature cross-sensitivity in FBGs |

### Comparison of the Three Technologies

| Attribute | Strain Gauge | Capacitive | Optical |
| --- | --- | --- | --- |
| Measured quantity | Surface strain | Displacement (gap or area) | Displacement or strain via light |
| Static measurement | Yes | Yes | Yes |
| Typical sensitivity | Moderate (foil) to high (semiconductor) | High, gap-dependent | High, design-dependent |
| Structural stiffness for given signal | Needs enough strain, so moderate stiffness | Can be stiffer or thinner, senses small displacement | Design-dependent |
| Temperature sensitivity | Managed with bridges and compensation | Low in differential designs, dielectric and expansion effects | Moderate, FBG needs compensation |
| Drift and creep | Bond creep possible | Generally low | Source aging (mitigated by ratiometric methods) |
| Hysteresis | Low with good bonding | Low | Low |
| EMI immunity | Needs shielding | Needs shielding and guarding | Excellent (especially fiber) |
| Contamination sensitivity | Low to moderate | High (gap) | High (optical path) |
| Overload tolerance | Depends on the flexure design | Gap can close and damage plates | Depends on the optics and mounting |
| Size | Moderate | Compact | Design-dependent |
| Electronics complexity | Precision amplification | Precision low-capacitance readout | Optics, detectors, interrogators (FBG) |
| Cost trend | Low to moderate, mature | Moderate | Moderate to high |
| Typical robotics use | General-purpose flange sensors | Compact, low-drift, gripper-integrated sensors | High-EMI, specialized, and research sensors |

Relative statements in the table are general trends and vary by product and implementation [Inference].

### Mapping Technology to Six-Axis Sensor Design

Multi-axis sensors combine several transducer channels distributed over the flexure so that each load component deflects a distinctive subset of channels.

- **Strain gauge six-axis sensors**: gauges bonded at locations of maximum strain on beams or spokes. Typically six or more bridges, wired so that each responds primarily to one force or moment component. Redundant bridges (more than six) improve conditioning and fault detection.
- **Capacitive six-axis sensors**: multiple electrode pairs around a flexure, with differential pairs positioned so that translation and tilt produce different combinations. Combining signals gives all six components.
- **Optical six-axis sensors**: several emitter-detector pairs or PSD elements arranged around the flexure, or FBGs on multiple structural members.

For any technology, the reading vector $\mathbf{s}$ relates to the wrench through the calibration matrix:

$$\mathbf{w} = \mathbf{C}\,(\mathbf{s} - \mathbf{s}_0)$$

and the technology affects how linear, temperature-stable, and low-coupling that map is.

**Example: Choosing a Technology**

A cell requires a wrist sensor for a robotic deburring application in a welding-adjacent area with large EMI from arc equipment, moderate temperature swings, and coolant mist. Required range is about 200 N with 0.2 N resolution.

- Strain gauge: robust and mature, with shielded, differential digital output near the sensor to handle EMI. Sealed housing handles mist.
- Capacitive: the gap is vulnerable to contamination and requires good sealing, and EMI on high-impedance nodes requires strong guarding.
- Optical (fiber-based): excellent EMI immunity, but fibers need protected routing on the robot and interrogator cost is higher.

**Output:** A sealed strain-gauge sensor with on-board digitization is a practical default for this scenario. A fiber-optic solution becomes attractive only if EMI cannot be controlled by shielding and digital transmission. Verify against manufacturer specifications.

### Selection Criteria

| Criterion | Question to Ask |
| --- | --- |
| Range and overload | What are the peak process and crash loads? |
| Resolution | What is the smallest force change that must be controlled or detected? |
| Stiffness and bandwidth | How stiff must the sensor be, and what is the control bandwidth? |
| Environment | EMI, temperature, coolant, dust, spatter, washdown requirements? |
| Drift tolerance | How long must the reading remain stable between tare operations? |
| Size and mass | What stack height and payload budget is available? |
| Interface | Analog, fieldbus, or Ethernet? Required latency? |
| Cost and availability | Budget and supplier support? |
| Safety requirements | Is a safety-rated function involved? |

### Common Error Sources by Technology

| Technology | Typical Error Sources | Mitigation |
| --- | --- | --- |
| Strain gauge | Bond creep, thermal apparent strain, lead resistance, EMI on analog lines, overload zero shift | Full bridges, temperature-compensated gauges, shielded or digital output, overload protection |
| Capacitive | Stray capacitance, dielectric contamination, gap drift, humidity | Differential design, guarding, sealing, electronics near electrodes |
| Optical | Source drift, misalignment, contamination, fiber bending loss, temperature cross-sensitivity (FBG) | Ratiometric detection, rigid optical mounts, protected fibers, reference gratings |

### Verification and Testing

1. **Static load test**: apply reference weights or a calibrated load frame in each axis, and compare with the reported wrench.
2. **Repeatability and hysteresis**: cycle up to rated load and back, and measure return to zero.
3. **Creep test**: hold a constant load for a defined time and record output drift.
4. **Temperature test**: measure zero and sensitivity over the operating temperature range.
5. **Cross-talk test**: apply load on one axis and record the response on the others.
6. **Noise test**: record output with no load and compute the RMS noise per axis.
7. **EMI check**: operate near the actual noise sources (drives, welding equipment) and check the noise floor.
8. **Overload recovery**: after a controlled overload within the rated capacity, confirm the zero returns to within specification.

### Failure Modes and Troubleshooting

| Symptom | Technology | Likely Cause | Remedy |
| --- | --- | --- | --- |
| Slow zero drift after power-up | All, especially strain gauge | Thermal warm-up | Allow warm-up, re-zero after stabilization |
| Sudden zero shift after a collision | Strain gauge | Overload, bond or gauge damage, loosened mount | Inspect, re-verify, recalibrate or replace |
| Noise bursts near drives or welders | Strain gauge, capacitive | EMI on analog lines | Shielding, grounding, digital output |
| Reading changes with humidity or coolant | Capacitive | Dielectric change or contamination in the gap | Improve sealing, clean, choose a sealed design |
| Cable movement changes readings | Capacitive (analog) | Cable parasitic capacitance change | Move electronics next to sensing plates, use digital transmission |
| Output falls gradually over months | Optical (LED-based) | Light source aging | Ratiometric detection, source monitoring, recalibration |
| Signal loss on one channel | Optical fiber | Fiber bend or break | Check routing and bend radius, replace fiber |
| Wavelength shift with temperature | FBG | Thermal cross-sensitivity | Add temperature-reference grating, compensate |
| Non-repeatable readings | All | Mounting stress or cable tension | Follow torque and flatness specs, add strain relief |
| Saturation | All | Range too low for events | Select a higher range or add crash protection |
| High cross-talk | All | Calibration drift, damaged flexure | Recalibrate, inspect the structure |

### Safety and Reliability Considerations

- Standard force/torque sensors using any of these technologies are generally equipment and process sensors, and are **not safety-rated by default**. Use in a safety function requires a risk assessment and components and architectures meeting the required performance level, for example under ISO 13849-1, with robot and collaborative requirements addressed per ISO 10218 and ISO/TS 15066 [verify current editions and applicability].
- Faults such as open bridges, lost optical signal, or communication loss should be detected and mapped to a safe reaction in the control system [Inference: required reaction depends on the application risk assessment].
- Overload can shift calibration without visible damage, so severe collisions should trigger a verification check.
- Manufacturer specifications vary by model, so validate range, accuracy, and environmental ratings on the actual installation.

### Conclusion

Strain gauge, capacitive, and optical sensing all convert the small deformation of a stiff flexure into an electrical signal, but they differ in what they measure and how they behave. Strain gauges sense surface strain through resistance change and offer a mature, robust, general-purpose solution when used in temperature-compensating bridges with good shielding. Capacitive sensors detect displacement with high sensitivity and low drift in compact packages, provided that the gap is protected and the electronics are placed close to the electrodes. Optical methods, including reflective, position-sensitive, and fiber Bragg grating approaches, offer excellent EMI immunity and multiplexing at the cost of optical alignment sensitivity, source stability concerns, and higher system cost. The best choice follows from range, resolution, stiffness, environment, drift tolerance, and cost, and it should be confirmed by calibration and testing on the installed sensor.

**Related Topics**

- Wheatstone bridge design and instrumentation amplifiers
- Capacitance-to-digital conversion and guarding techniques
- Fiber Bragg grating interrogation and temperature compensation
- Flexure design and strain distribution in multi-axis load cells
- Six-axis force/torque sensor principles
- Calibration matrix identification and cross-talk correction
- Temperature compensation and drift management
- Tactile sensing technologies for gripper fingertips
- Overload protection for force/torque sensors