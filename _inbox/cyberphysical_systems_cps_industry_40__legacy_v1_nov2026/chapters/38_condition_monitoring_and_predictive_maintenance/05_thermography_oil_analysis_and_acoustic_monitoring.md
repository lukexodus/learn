## Thermography, Oil Analysis, and Acoustic Monitoring


### Introduction

Vibration is the primary condition-monitoring (CM) technique for rotating machinery, but many failure mechanisms are visible earlier or more clearly through other physical channels. Three of these channels are the subject of this item:

- **Infrared thermography** measures surface temperature fields, which reveal electrical resistance faults, friction, cooling problems, and flow or insulation anomalies.
- **Oil analysis** (tribology-based monitoring) examines the lubricant for degradation, contamination, and wear debris. It is the only common technique that directly inspects material shed from wearing surfaces.
- **Acoustic monitoring** covers audible sound, airborne and structure-borne ultrasound, and acoustic emission (AE). It detects friction, impacts, turbulent leaks, electrical discharges, and crack or rub events, often earlier than vibration for slow or lightly loaded components.

In a Cyber-Physical System (CPS) and Industry 4.0 setting, these methods feed a condition-monitoring pipeline. Fixed thermal cameras, inline oil sensors, ultrasonic and AE nodes, and microphone arrays produce data that edge analytics reduce to features. Platform services fuse the features with process context and maintenance records to drive predictive maintenance decisions.

**Key Points**

- Each technique senses a different stage of a failure's progression, as the P-F curve below shows. Combining them widens the warning window.
- Thermography is a surface measurement. Accuracy depends on emissivity, reflected temperature, distance, and load, so a calibrated procedure matters as much as the camera.
- Oil analysis answers three questions: is the oil still fit for purpose, is it contaminated, and is the machine wearing? Results are trend-based and depend on consistent sampling.
- Acoustic methods are passive and sensitive to high-frequency events, but they are also sensitive to background noise, sensor coupling, and mounting.
- No single technique is sufficient. Fault diagnosis improves when evidence from several modalities agrees.

---

### Detection Windows and Technique Selection

#### P-F Curve and Relative Detection Stages

The P-F curve plots functional condition against time. P marks the first point at which a developing failure is detectable, and F marks functional failure. The interval between them is the time available to plan an intervention. Different technologies reach point P at different times.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Schematic P-F curve with the typical relative order in which monitoring techniques detect a developing failure">
<rect width="760" height="400" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">P-F Curve and Typical Detection Order (svg_diagram)</text>
<line x1="60" y1="335" x2="730" y2="335" stroke="#333333" stroke-width="2" />
<line x1="60" y1="335" x2="60" y2="50" stroke="#333333" stroke-width="2" />
<polyline points="60,80 200,82 300,90 360,105 420,128 480,160 540,200 600,245 660,290 700,318" fill="none" stroke="#1f4e99" stroke-width="3" stroke-linejoin="round" />
<line x1="300" y1="90" x2="300" y2="335" stroke="#8e44ad" stroke-dasharray="4,4" />
<line x1="360" y1="105" x2="360" y2="335" stroke="#2c7a3f" stroke-dasharray="4,4" />
<line x1="420" y1="128" x2="420" y2="335" stroke="#c0392b" stroke-dasharray="4,4" />
<line x1="480" y1="160" x2="480" y2="335" stroke="#d35400" stroke-dasharray="4,4" />
<line x1="560" y1="215" x2="560" y2="335" stroke="#7f8c8d" stroke-dasharray="4,4" />
<line x1="660" y1="290" x2="660" y2="335" stroke="#111111" stroke-dasharray="4,4" />
<circle cx="300" cy="90" r="6" fill="#8e44ad" />
<circle cx="360" cy="105" r="6" fill="#2c7a3f" />
<circle cx="420" cy="128" r="6" fill="#c0392b" />
<circle cx="480" cy="160" r="6" fill="#d35400" />
<circle cx="560" cy="215" r="6" fill="#7f8c8d" />
<circle cx="660" cy="290" r="6" fill="#111111" />
<text x="300" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#8e44ad">P</text>
<text x="700" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">F</text>
<text x="300" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#8e44ad">Ultrasound / AE</text>
<text x="360" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2c7a3f">Oil analysis</text>
<text x="420" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">Vibration</text>
<text x="480" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#d35400">Thermography</text>
<text x="560" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f8c8d">Audible noise</text>
<text x="660" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Heat, smoke</text>
<text x="395" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Time toward functional failure</text>
<text x="22" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333" transform="rotate(-90 22 195)">Condition / function</text>
</svg>

This is a schematic. [Inference: the ordering varies by failure mode, load, lubrication regime, and sensor placement. For example, a loose electrical connection is detected by thermography long before any other method, and lubricant contamination can be detected by oil analysis before any mechanical damage exists.]

#### Fault-to-Technique Matrix

| Fault or condition | Thermography | Oil analysis | Ultrasound / AE / acoustic |
| --- | --- | --- | --- |
| Loose or corroded electrical connection | Strong (hot joint) | Not applicable | Moderate (corona, arcing, tracking) |
| Phase imbalance or overloaded circuit | Strong (uneven heating) | Not applicable | Weak |
| Motor winding or cooling problem | Strong (hot spots, blocked airflow) | Not applicable | Weak |
| Rolling bearing wear | Late (temperature rise) | Strong (wear metals, particle count) | Strong (early high-frequency friction and impacts) |
| Bearing lubrication starvation | Moderate (friction heating) | Moderate (grease or oil condition) | Strong (amplitude rise, drops after lubrication) |
| Slow-speed bearing (below roughly tens of rpm) | Weak | Moderate | Strong (AE) |
| Gear wear or pitting | Moderate (gearbox temperature) | Strong (iron, particle shape, particle count) | Moderate |
| Hydraulic pump wear | Moderate | Strong (particles, viscosity, contamination) | Moderate (cavitation noise) |
| Compressed air, steam, gas, or vacuum leak | Limited (steam, cold expansion zones) | Not applicable | Strong (turbulent leak noise) |
| Steam trap failure | Strong (upstream/downstream temperatures) | Not applicable | Strong |
| Coupling misalignment | Moderate (coupling heat) | Weak | Weak |
| Water, coolant, or dirt ingress | Weak | Strong | Weak |
| Cavitation | Weak | Weak | Strong (broadband high-frequency noise) |
| Insulation or refractory degradation | Strong (heat loss mapping) | Not applicable | Weak |

---

### Infrared Thermography

#### Physical Principles

Every object above absolute zero emits electromagnetic radiation. The spectral radiant exitance of a blackbody follows Planck's law:

$$M_\lambda(T)=\frac{2\pi hc^2}{\lambda^5}\,\frac{1}{e^{hc/(\lambda k_B T)}-1}$$

The total radiant exitance of a real (gray) surface with emissivity $\varepsilon$ follows the Stefan-Boltzmann law, and the wavelength of peak emission follows Wien's displacement law:

$$M=\varepsilon\sigma T^4,\qquad \lambda_{max}T\approx2898\ \mu\text{m·K}$$

For surfaces near room temperature the peak lies near 10 µm, which is why general-purpose cameras operate in the long-wave infrared (LWIR) band of roughly 7.5 to 14 µm. Hot processes and flames favor the mid-wave infrared (MWIR) band of about 3 to 5 µm.

#### The Radiometric Measurement Equation

A camera never sees only the target. The detector receives the sum of emission from the object, reflection of surrounding radiation off the object, and emission or absorption by the atmosphere:

$$W_{tot}=\varepsilon\tau\,W_{obj}+(1-\varepsilon)\tau\,W_{refl}+(1-\tau)\,W_{atm}$$

Here $\tau$ is atmospheric transmittance, $W_{refl}$ is radiance from the reflected apparent temperature, and $W_{atm}$ is radiance from the atmosphere. Solving for the object radiance:

$$W_{obj}=\frac{W_{tot}-(1-\varepsilon)\tau\,W_{refl}-(1-\tau)\,W_{atm}}{\varepsilon\tau}$$

For a quick hand calculation with a broadband approximation $W\propto T^4$ and $\tau\approx1$:

$$T_{obj}\approx\left(\frac{T_{app}^4-(1-\varepsilon)\,T_{refl}^4}{\varepsilon}\right)^{1/4}$$

with all temperatures in kelvin. Real cameras use a calibrated band-limited radiometric function, so use this relation only for estimating the size of the error.

**Example**: A camera set to $\varepsilon=1$ reads an apparent $80\,°\text{C}$ on a surface whose true emissivity is $0.70$, with a reflected apparent temperature of $20\,°\text{C}$. The corrected temperature is about $98\,°\text{C}$. Ignoring emissivity underestimates the surface temperature by roughly 18 K.

#### Emissivity and Reflection

| Surface | Typical emissivity | Comment |
| --- | --- | --- |
| Bare polished copper or aluminum | 0.02 to 0.10 | Highly reflective, so readings are unreliable without treatment |
| Oxidized copper or steel | about 0.6 to 0.8 | Varies strongly with oxide layer |
| Anodized aluminum | about 0.7 to 0.8 | Coating dependent |
| Painted surfaces, rubber, ceramic | about 0.90 to 0.97 | Good targets |
| Electrical tape | about 0.95 | Used as a local reference patch |

These are typical ranges. Measure emissivity on site where accuracy matters, for example by heating a sample to a known temperature, by comparing against a patch of electrical tape or high-emissivity paint at the same temperature, or by using a contact reference. Low-emissivity metal parts, such as bare bus bars, should be inspected at an insulated joint, a bolted lug, or a painted or taped location where possible.

Reflection of nearby hot objects (the sun, lamps, other equipment) produces false hot spots on shiny surfaces. Change the viewing angle: a real thermal anomaly stays attached to the component, while a reflection moves.

#### Camera and Optics Selection

| Parameter | Typical values | Meaning |
| --- | --- | --- |
| Detector type | Uncooled microbolometer (LWIR), cooled photon detector (MWIR) | Uncooled is standard for CM, cooled for high speed or high-sensitivity work |
| Thermal sensitivity (NETD) | Roughly 30 to 50 mK uncooled, lower for cooled | Smallest temperature difference resolved |
| Accuracy | Commonly specified as about ±2 °C or ±2% of reading | Verify the datasheet; excludes emissivity errors |
| Resolution | 160×120 to 640×480 and higher | More pixels allow longer standoff distance |
| Field of view | 12° to 45° (interchangeable lenses) | Narrow lenses for substations, wide for panels |

Spatial resolution is expressed as the instantaneous field of view (IFOV, in milliradians). The footprint of one pixel at distance $d$ is:

$$s_{pixel}=\text{IFOV}\times d$$

An accurate temperature measurement requires the target to cover a block of pixels, often at least about 3×3, because optical blur and detector response reduce the apparent temperature of small targets.

**Example**: A 320-pixel-wide camera with a $24°$ horizontal field of view has an IFOV of $0.4189/320\approx1.31$ mrad. At $3\,\text{m}$ one pixel covers about $3.9\,\text{mm}$, so a reliable reading needs a target at least about $12\,\text{mm}$ wide.

#### Inspection Procedure

ISO 18434-1:2008 introduces the use of infrared thermography for machinery condition monitoring and describes the types of procedures, guidance on severity criteria, methods and safety recommendations, data interpretation and reporting, and procedures for compensating for reflected temperature, emissivity, and attenuating media. A typical workflow: [afnor](https://www.boutique.afnor.org/standard/nf-iso-18434-1/condition-monitoring-and-diagnostics-of-machines-thermography-part-1-general-procedures/article/694650/fa140057)

1. Define the route, the targets, and the operating state required (steady load, thermal equilibrium).
2. Set emissivity, reflected apparent temperature, distance, relative humidity, and ambient temperature in the camera.
3. Capture radiometric images (keep the raw radiometric file, not just a screen capture) and a visible-light reference image.
4. Record the operating load, ambient conditions, wind, and sun exposure for each image.
5. Compare against similar components, against baseline images, and against absolute temperature limits.
6. Report with location, temperatures, assumptions, severity, and recommended action.

Safety note: inspection of energized electrical equipment requires compliance with applicable electrical safety rules (for example arc-flash risk assessment and PPE), and viewing windows or removed covers change the risk. Follow site procedures.

#### Qualitative and Quantitative Methods

- **Qualitative (pattern recognition)**: look for unexpected patterns, such as a single hot phase or an uneven heat distribution across a motor housing.
- **Comparative**: compare components that should be at similar temperature under similar load (three phases, parallel motors, identical bearings).
- **Baseline / trend**: compare against a stored reference image or temperature at the same operating state.
- **Absolute**: compare against component temperature limits.

Comparative methods are robust because they cancel several systematic errors (emissivity, ambient) that affect both targets equally.

#### Load Dependence and Normalization

Resistive heating scales with current squared, so the temperature rise above ambient grows approximately as $I^2$:

$$P=I^2R,\qquad \Delta T\propto I^{2}$$

To compare a measurement taken at partial load with the rated condition:

$$\Delta T_{rated}\approx\Delta T_{meas}\left(\frac{I_{rated}}{I_{meas}}\right)^{m}$$

with $m=2$ in the idealized case. Some inspection guidance uses a smaller exponent (roughly 1.6) to account for convective and nonlinear effects [Unverified: confirm the exponent and any minimum-load requirement, often cited around 40% of rated load, in the applicable standard or procedure]. Readings at very low load are unreliable and can hide serious defects.

**Example**: A connection shows $\Delta T=12\,\text{K}$ at 60% of rated current. Normalized to rated load with $m=2$ gives about $33\,\text{K}$, and with $m=1.6$ gives about $27\,\text{K}$. Both are far more serious than the raw reading suggests.

#### Severity Criteria

Severity is judged using a combination of the temperature rise relative to similar components, the rise above ambient, and the absolute temperature relative to component limits. Absolute limits come from manufacturer data. For example, motor winding insulation classes are commonly rated B (130 °C), F (155 °C), and H (180 °C).

Illustrative priority scheme using the temperature difference between similar components under similar load [Unverified: published criteria differ between organizations and standards, so use the criteria specified by your site, insurer, or applicable standard]:

| Priority | $\Delta T$ vs similar component | Typical response |
| --- | --- | --- |
| P4 | below about 1 K | Normal |
| P3 | about 1 to 3 K | Possible deficiency, monitor and record |
| P2 | about 4 to 15 K | Probable deficiency, repair at next opportunity |
| P1 | above about 15 K, or any absolute limit exceeded | Major discrepancy, repair as soon as practical |

Thermal aging provides a physical reason to care about moderate overtemperature. Insulation life follows an Arrhenius-type relation:

$$L\propto\exp\!\left(\frac{E_a}{k_B T}\right)$$

A common rule of thumb is that insulation life roughly halves for each 10 K of sustained overtemperature. Treat this as an approximation for a given material, not a design guarantee.

#### Applications

| Domain | Typical targets | Indicators |
| --- | --- | --- |
| Electrical | Bus bars, lugs, breakers, fuses, contactors, transformers, switchgear | Single hot phase, hot joint, uneven load sharing |
| Rotating machinery | Motor housings, bearings, couplings, belts, gearbox casings | Hot bearing housing, hot coupling, asymmetry |
| Process and utilities | Steam traps, heat exchangers, pipes, refractories, tanks | Blocked tubes, fouling, insulation loss, liquid level |
| Buildings and enclosures | Control cabinets, cable trays | Hot components, poor ventilation |

#### Fixed and Edge-Based Thermography

Fixed thermal cameras and thermal imaging sensors can monitor critical assets continuously. A typical edge pipeline:

1. Acquire radiometric frames from a camera over a standard video or machine-vision interface.
2. Register frames to a reference using fixed regions of interest (ROIs), with automatic realignment for camera drift.
3. Extract ROI statistics: maximum, mean, percentile temperature, and gradients. Compute the difference between ROIs of similar components.
4. Compensate for ambient and load using process data.
5. Publish features and send a full frame only when an alarm triggers.

Physics-informed residual monitoring uses a lumped thermal model of the component to predict its expected temperature:

$$C\frac{dT}{dt}=P_{loss}-\frac{T-T_{amb}}{R_{th}}$$

At steady state $T=T_{amb}+P_{loss}R_{th}$. A persistent residual between measured and predicted temperature, beyond a statistical limit, indicates a changing loss, cooling, or contact condition even when the absolute temperature remains within limits.

#### Limitations

- Surface temperature only. Enclosure covers, glass, and water layers block radiation, and internal faults may show up late or not at all.
- Dependent on emissivity, reflections, wind, solar loading, and viewing angle.
- A snapshot may miss intermittent faults or load-dependent defects.
- Low-resolution cameras give poor accuracy on small components at distance.

---

### Oil Analysis

#### Purpose and Scope

Lubricant analysis, also called tribology-based monitoring, extracts diagnostic information from three areas:

| Category | Question | Typical measurements |
| --- | --- | --- |
| Lubricant condition | Is the oil still fit for service? | Viscosity, acid number (TAN), base number (TBN), oxidation and nitration (FTIR), additive depletion, remaining antioxidant |
| Contamination | What has entered or formed in the oil? | Water, particles, fuel, glycol, soot, process fluids |
| Wear debris | What is wearing and how fast? | Elemental analysis (spectrometry), particle counting, ferrous density, ferrography, particle morphology |

#### Sampling

Result quality is limited by sampling quality. Poor sampling is the most common source of misleading results.

- Sample from a consistent location in a turbulent, well-mixed zone, ideally on a dedicated sampling valve in a live flow, not from a drain or the bottom of a sump.
- Sample with the machine at or near operating temperature, shortly after shutdown or while running, using the same procedure every time.
- Use clean, labeled sample containers and clean tubing, flush the line before sampling, and avoid cross-contamination.
- Record machine ID, operating hours, oil age, hours since last top-up, top-up volume, and sampling point.
- Do not sample immediately after an oil change or a large top-up if the aim is to trend wear.

Illustrative sampling intervals (set by criticality, oil volume, operating environment, and failure history):

| Asset | Typical interval |
| --- | --- |
| Critical gearbox or turbine | Monthly to quarterly, plus online sensors where justified |
| Hydraulic system | Monthly to quarterly |
| Engine | Per oil-change interval or about every 250 h |
| Large low-risk gearbox | Quarterly to semiannually |

[Unverified: intervals are guidelines. Use an intensity matched to criticality and observed degradation rate.]

#### Particle Contamination: Cleanliness Codes

ISO 4406:2021 is the fourth edition of the method for coding the level of contamination by solid particles in hydraulic fluid power fluids, published in January 2021. The code converts particle counts into broad classes, where an increase of one code number generally means a doubling of the contamination level. [iso](https://www.iso.org/standard/79716.html)[bsigroup](https://knowledge.bsigroup.com/products/hydraulic-fluid-power-fluids-method-for-coding-the-level-of-contamination-by-solid-particles-2)

The code has three numbers, which correspond to particle counts at ≥4 µm(c), ≥6 µm(c), and ≥14 µm(c). For example, 19/17/14 means 2500 to 5000, 640 to 1300, and 80 to 160 particles per millilitre at those sizes respectively. [safetyculture](https://safetyculture.com/topics/lubrication-management/iso-4406)

Each code number corresponds to a range of counts per millilitre. Using the standard's rounded boundaries (upper limit of each code):

| Code | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Particles per mL (above, up to) | 80 to 160 | 160 to 320 | 320 to 640 | 640 to 1300 | 1300 to 2500 | 2500 to 5000 | 5000 to 10 000 | 10 000 to 20 000 | 20 000 to 40 000 |

Particles may be counted by automatic optical particle counters (calibrated per the relevant ISO methods), by pore-blockage devices for opaque or aerated fluids, or by microscope counting on a membrane filter. Ensure results use the same method and units, since different counting methods are not directly interchangeable.

Target cleanliness depends on component clearances, pressure, and reliability goals. Typical illustrative targets [Unverified: always use equipment manufacturer guidance]:

| System | Illustrative target code |
| --- | --- |
| Servo and high-pressure hydraulics | around 16/14/11 or cleaner |
| General industrial hydraulics | around 18/16/13 |
| Gearboxes and circulating systems | around 17/15/12 to 18/16/13 |

Contamination-control practice then follows from the target: filtration, breather filters, sealing, clean top-up procedures, and kidney-loop filtration.

#### Lubricant Condition Tests

| Test | Typical method family | What it indicates |
| --- | --- | --- |
| Kinematic viscosity at 40 °C and 100 °C | ASTM D445 | Wrong oil, thermal breakdown, fuel dilution (decrease), oxidation or soot (increase) |
| Viscosity index | ASTM D2270 | Viscosity-temperature behavior, shear of polymer additives |
| Total acid number | ASTM D664, D974 | Oxidation and acidic by-products |
| Total base number | ASTM D2896, D4739 | Remaining alkaline reserve (engine and marine oils) |
| Water | Karl Fischer (ASTM D6304), FTIR, crackle test, sensors | Water ingress, condensation, leaking coolers |
| FTIR trending | ASTM E2412 | Oxidation, nitration, sulfation, soot, glycol, additive depletion |
| Elemental analysis | ASTM D5185 (ICP), D6595 (RDE) | Wear metals, contaminants, additives |
| Remaining antioxidant | ASTM D6971 (RULER) | Remaining useful life of antioxidant package |
| Oxidation stability | ASTM D2272 (RPVOT) | Oxidation resistance of turbine and similar oils |
| Particle count | ISO 4406 reporting, ASTM D7647 | Cleanliness, early wear |

[Unverified: standard designations and edition years change. Confirm against the current catalogue.]

Viscosity is the most fundamental property: it controls film thickness. Oil grades such as the ISO VG system are defined by their kinematic viscosity at 40 °C with a tolerance of ±10% around the nominal value. A common practice is to flag a change beyond about 10% of the new-oil value as caution and about 20 to 25% as critical, but limits depend on the application.

Oxidation follows Arrhenius kinetics, with a common rule of thumb that oxidation rate roughly doubles for every 10 K increase in bulk oil temperature. Heat management therefore extends oil life.

#### Wear Debris and Elemental Analysis

Spectrometric analysis reports concentrations in parts per million (ppm, mg/kg). Typical interpretations (confirm against the machine's metallurgy):

| Element | Typical wear or contamination source |
| --- | --- |
| Iron (Fe) | Gears, shafts, rolling bearings, cylinders, pump parts |
| Copper (Cu) | Bronze bushings, cages, thrust washers, oil coolers |
| Tin (Sn), Lead (Pb) | Babbitt and bearing overlays |
| Aluminum (Al) | Pistons, bearing alloys, housings |
| Chromium (Cr) | Piston rings, shafts, coatings |
| Silicon (Si) | Dirt ingress (or silicone anti-foam and sealants) |
| Sodium (Na), Potassium (K), Boron (B) | Coolant ingress, some additives, process contamination |
| Zinc (Zn), Phosphorus (P), Calcium (Ca), Magnesium (Mg), Molybdenum (Mo) | Additive package, so the depletion or mismatch indicates a changed or degraded oil |

Rotating disc electrode and ICP techniques respond best to particles up to roughly 5 to 10 µm [Unverified: the size limit depends on instrument and preparation]. Large particles from severe wear or fatigue are under-reported or missed, so a normal ppm value does not exclude advanced damage. Pair spectrometry with particle counting and ferrous measurement.

Common wear-debris techniques:

- **Ferrous density measurements** (such as the PQ index or direct-reading ferrography) quantify magnetic wear debris including large particles.
- **Analytical ferrography** deposits particles on a slide and examines their morphology under a microscope. Shape correlates with mechanism: fine rubbing wear, cutting wear (curled chips), severe sliding wear (large with striations), fatigue spalls (flat chunks), and laminar particles (from rolling contacts).
- **Filter debris analysis and magnetic chip detectors** capture large particles directly and provide a strong late-stage warning.

#### Interpreting Multiple Parameters Together

| Pattern | Likely interpretation |
| --- | --- |
| Fe, particle count, and ferrous density all rising | Active mechanical wear |
| Si rising with particle count | Dirt ingress (breather, seals, make-up oil) |
| Na, K, B rising with water | Coolant leak |
| Viscosity falling, fuel signature in FTIR | Fuel dilution |
| TAN rising, viscosity rising, oxidation (FTIR) rising | Oxidation, overheating, or overextended oil life |
| Viscosity rising with soot | Combustion by-products (engines) |
| Additive elements falling | Additive depletion or wrong oil |
| Water above limit with particle rise | Corrosion and abrasive wear risk, check seals and breathers |
| Sudden step increase in a metal | Possible component change, top-up with different oil, or a one-off event, so verify against maintenance history |

#### Trending and Alert Limits

Limits come from several sources: manufacturer or oil supplier limits, standards and guidelines, statistical analysis of fleet history, and the machine's own baseline.

A statistical limit from fleet or baseline data of a parameter with mean $\mu$ and standard deviation $\sigma$ is:

$$L_{caution}=\mu+2\sigma,\qquad L_{critical}=\mu+3\sigma$$

Rate of change is often more informative than the absolute value:

$$\dot{c}\approx\frac{\Delta c}{\Delta t}\ \ [\text{ppm per operating hour}]$$

Use operating hours (not calendar time) and note oil changes and top-ups.

Make-up oil and oil losses mask wear trends because they dilute the debris concentration. For a sump holding oil mass $m$ with a wear-metal generation rate $g$ (mg/h) and oil replacement or loss rate $q$ (kg/h):

$$m\frac{dc}{dt}=g-qc\quad\Rightarrow\quad c_{ss}=\frac{g}{q},\quad \tau=\frac{m}{q}$$

where $c$ is in ppm (mg/kg).

**Example**: With $g=2\,\text{mg/h}$, $q=0.05\,\text{kg/h}$, and $m=200\,\text{kg}$, the steady-state concentration is $40\,\text{ppm}$, reached with a time constant of about $4000\,\text{h}$. A system with heavy top-up can hide a developing problem for a long time, so track cumulative wear, not just concentration.

#### Online and Inline Oil Sensors

| Sensor | Measures | Typical use |
| --- | --- | --- |
| Inline particle counter (optical or pore blockage) | Particle counts and ISO code | Hydraulics, lubrication systems |
| Inductive wear debris sensor | Ferrous and non-ferrous particle events by size | Gearboxes, wind turbines, large engines |
| Moisture sensor (relative saturation) | Dissolved water as a percentage of saturation | Hydraulics, turbines, gearboxes |
| Dielectric / permittivity sensor | Oil degradation, contamination (a combined indicator) | Fleet and engine monitoring |
| Viscosity and density sensor | Viscosity, density, temperature | Critical gearboxes, engines |
| Magnetic chip detector with electronics | Ferrous debris events | Aviation, drivetrain |

Relative saturation matters more than ppm for water: the same water content can be harmless in warm oil and free water in cold oil, because saturation depends on temperature:

$$RS=\frac{W}{W_{sat}(T)}\times100\%$$

Alarm when relative saturation approaches a fraction of full saturation, so free water never forms.

Online sensors provide continuous data and detect rapid events, but laboratory analysis remains necessary for detailed chemistry, calibration, and confirmation. Together they form a layered strategy.

#### Oil Analysis Workflow

```mermaid
flowchart TD
    A["Sample at defined point and interval"] --> B["Record context: hours, top-ups, load"]
    B --> C["Lab or online tests"]
    C --> D["Lubricant condition: viscosity, TAN, FTIR"]
    C --> E["Contamination: water, particles, fuel, glycol"]
    C --> F["Wear: elements, ferrous density, ferrography"]
    D --> G["Compare with limits and baseline"]
    E --> G
    F --> G
    G --> H{"Any parameter out of limit or trending?"}
    H -->|"No"| I["Continue routine sampling"]
    H -->|"Contamination"| J["Fix ingress, filter, flush, resample"]
    H -->|"Degradation"| K["Plan oil change or conditioning"]
    H -->|"Wear"| L["Increase sampling, correlate with vibration and thermography, inspect"]
    J --> M["Resample to confirm"]
    K --> M
    L --> M
```

---

### Acoustic Monitoring

#### Acoustic Domains

| Domain | Frequency range (typical) | Sensor | Typical applications |
| --- | --- | --- | --- |
| Audible sound | about 20 Hz to 20 kHz | Microphones, sound level meters, microphone arrays | Overall noise, abnormal sound detection, source mapping |
| Airborne ultrasound | about 20 kHz to 100 kHz | Ultrasonic microphones, handheld heterodyne detectors, acoustic cameras | Leaks, electrical discharge, valves, steam traps |
| Structure-borne ultrasound | about 20 kHz to 100 kHz | Contact sensors (accelerometer-type or piezo) | Bearings, gears, lubrication |
| Acoustic emission | about 100 kHz to 1 MHz | Resonant or wideband piezoelectric AE sensors, preamplifiers | Slow-speed bearings, rub, crack growth, tool wear, tank floor corrosion |

Ultrasound condition monitoring is a passive technique that detects high-frequency acoustic events caused by turbulent flow, ionization events, and friction, which in turn arise from incorrect machinery operation or developing faults. ISO 29821:2018 gives guidance on establishing severity assessment criteria for anomalies identified by airborne and structure-borne ultrasound, specifies methods and requirements for ultrasonic examination including safety recommendations and sources of error, and covers data interpretation, assessment criteria, and reporting. A 2026 edition appears in publisher preview listings (ISO 29821:2026), so confirm which edition applies. ISO 22096:2007 specifies general principles for applying acoustic emission to machinery condition monitoring and diagnostics, and covers structure-borne measurements only. [preview ISO+29821 1 2011 +3](https://webstore.ansi.org/preview-pages/ISO/preview_ISO+29821-1-2011.pdf)

#### Acoustic Fundamentals

Sound pressure level (SPL) is defined relative to the reference pressure in air $p_0=20\ \mu\text{Pa}$:

$$L_p=20\log_{10}\!\left(\frac{p_{rms}}{p_0}\right)\ \ [\text{dB}]$$

Levels from independent sources add on a power basis:

$$L_{total}=10\log_{10}\!\left(\sum_i10^{L_i/10}\right)$$

In a free field, level falls with distance following the inverse square law:

$$L_2=L_1-20\log_{10}\!\left(\frac{r_2}{r_1}\right)$$

**Example**: Two independent sources of $85\,\text{dB}$ each combine to $88\,\text{dB}$ (an increase of about 3 dB). Moving from 1 m to 4 m reduces the level by 12 dB in a free field. A pressure of $0.2\,\text{Pa}$ corresponds to $80\,\text{dB}$.

Ultrasound is short-range and directional. Atmospheric absorption rises steeply with frequency, on the order of 1 dB per metre near 40 kHz [Inference: varies with temperature and humidity]. This is a benefit for source localization because ultrasound from a leak or discharge is hard to hear beyond a short distance but is easy to locate with a directional probe.

Speed of sound in air increases with temperature:

$$c\approx331.3+0.606\,T_{°C}\ \ [\text{m/s}]$$

#### Airborne Ultrasound: Leaks, Electrical Discharge, and Valves

**Leak detection.** A pressurized gas escaping through a small orifice generates turbulent flow whose broadband noise extends into the ultrasonic band. A detector (directional probe or acoustic imager) locates the source and estimates relative severity from amplitude. For choked flow of an ideal gas through an orifice of area $A$, discharge coefficient $C_d$, upstream absolute pressure $p_0$, and temperature $T_0$:

$$\dot{m}=C_dAp_0\sqrt{\frac{\gamma}{RT_0}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

The flow is choked when $p_0/p_a$ exceeds about $1.89$ for air. The mass flow converts to free-air volumetric flow using free-air density.

**Example**: A 1 mm hole at 7 bar gauge with $C_d=0.65$ leaks roughly $0.8\,\text{L/s}$ of free air. Many such leaks add up to a significant continuous energy loss. Estimates from ultrasound amplitude alone are rough because amplitude depends on leak geometry, distance, and frequency band, so use calibrated references where quantification matters.

**Electrical discharge.** Corona, tracking, and arcing in switchgear and insulators produce ultrasonic emissions from ionization events and are often detected by airborne ultrasound or a combination with thermography and visual inspection. Heterodyne conversion makes the signal audible.

**Valves and steam traps.** Leaking or stuck-open valves and failed traps produce turbulent flow noise. Compare the ultrasonic signature upstream and downstream, together with temperature readings, to assess state.

**Heterodyning.** A handheld detector mixes the ultrasonic signal with a local oscillator to shift it into the audible band:

$$f_{audible}=|f_{ultra}-f_{LO}|$$

For example, a $40\,\text{kHz}$ component mixed with a $39\,\text{kHz}$ oscillator is heard as $1\,\text{kHz}$.

#### Structure-Borne Ultrasound: Bearings, Gears, and Lubrication

Contact sensors (or sensors mounted on bearing housings) pick up high-frequency stress waves from asperity contact, impacts at defects, and lubricant film breakdown. Typical processing:

1. Band-pass filter around a sensor-sensitive or low-noise band (for example about 36 to 44 kHz for many handheld instruments).
2. Compute RMS level and report it in dB relative to a reference. Amplitude changes in dB are compared with the bearing's own baseline.
3. Compute impulsiveness features (crest factor, kurtosis).
4. Demodulate (envelope detection) and take the spectrum to identify defect repetition rates.

The dB change relative to baseline is:

$$\Delta L=20\log_{10}\!\left(\frac{A_{now}}{A_{base}}\right)$$

A change of 6 dB corresponds to a doubling of amplitude. Vendor and practitioner guidance often uses rising dB levels over the baseline as staged warnings (for example, increases of about 8 dB, 12 dB, and 16 dB over baseline for early, advanced, and severe conditions). [Unverified: these thresholds come from vendor practice, are not standardized, and depend on sensor, mounting, speed, and load. Establish baselines per bearing.]

Defect repetition frequencies in the demodulated spectrum follow bearing kinematics. For a bearing with $n$ rolling elements, ball diameter $d$, pitch diameter $D$, contact angle $\theta$, and shaft frequency $f_r$ (inner ring rotating, outer ring fixed), the outer-race defect frequency is:

$$\text{BPFO}=\frac{n}{2}f_r\left(1-\frac{d}{D}\cos\theta\right)$$

Ultrasound is also used to guide **lubrication**: a bearing starved of lubricant shows rising ultrasonic amplitude, which falls as grease is applied. Apply grease in small increments while watching the level, and stop when the level returns to baseline. This avoids both under- and over-lubrication, since excess grease raises friction and temperature.

#### Acoustic Emission

AE refers to transient elastic waves generated by rapid energy release inside a material, such as crack growth, plastic deformation, friction, impacts, or corrosion. Typical AE sensors are piezoelectric devices, often resonant near 150 kHz, coupled with a couplant and followed by a preamplifier. AE systems detect and characterize "hits": signal bursts that cross a threshold.

Common hit parameters:

| Parameter | Definition |
| --- | --- |
| Amplitude | Peak voltage of the hit, usually expressed in dBAE relative to 1 µV at the preamplifier input |
| Counts | Number of threshold crossings during the hit |
| Duration | Time from first to last threshold crossing |
| Rise time | Time from first crossing to peak amplitude |
| Energy | Integral of the squared signal (for example the MARSE measure) |
| Average signal level (ASL) | Averaged amplitude level over a time window |

Amplitude on the dBAE scale is:

$$A_{dB_{AE}}=20\log_{10}\!\left(\frac{V_{peak}}{1\ \mu\text{V}}\right)$$

**Source location** uses the time-of-arrival difference at multiple sensors. For linear location between two sensors a distance $L$ apart, with wave velocity $v$ and arrival time difference $\Delta t=t_2-t_1$, the source distance from sensor 1 is:

$$x=\frac{L-v\,\Delta t}{2}$$

Planar and volumetric location use more sensors and hyperbolic or iterative solutions.

AE is particularly useful for slow-rotating bearings and shafts (where vibration energy is too low to detect defects), for crack monitoring on structures and pressure equipment, for tool and process monitoring, and for rubs. The main challenges are strong wave attenuation (which requires sensors near the source), sensitivity to mounting and couplant, large data volumes, and noise from hydraulic or electrical sources. Use hit-driven (triggered) acquisition and edge feature extraction rather than streaming raw waveforms.

#### Audible Sound, Microphone Arrays, and Acoustic Cameras

Microphones capture machine sound for overall level monitoring, operator-style "listening" automation, and anomaly detection. A microphone array with beamforming creates a map of sound sources (an acoustic camera) overlaid on a visual image. Delay-and-sum beamforming steers an array of $M$ microphones toward direction $\mathbf{u}$:

$$b(t;\mathbf{u})=\sum_{m=1}^{M}w_m\,x_m\!\left(t-\tau_m(\mathbf{u})\right),\qquad \tau_m=\frac{\mathbf{r}_m\cdot\mathbf{u}}{c}$$

where $\mathbf{r}_m$ is the position of microphone $m$ and $w_m$ is an optional weight. The angular resolution is roughly $1.22\lambda/D$ for an array of aperture $D$, so a large aperture or a short wavelength is required for sharp localization. Ultrasonic acoustic imagers use compact arrays at frequencies where the wavelength is a few millimetres.

Machine-sound analytics typically convert the signal to a log-mel spectrogram and apply an unsupervised anomaly detector (autoencoder, Mahalanobis distance on band energies, one-class models) because failure examples are rare. Public datasets such as MIMII and the DCASE machine anomalous sound detection challenge data are commonly used for development. [Inference: lab-trained models often degrade in noisy factory conditions, so test with on-site noise.]

#### Practical Considerations

- Mount contact sensors on a rigid, clean surface. Use the same location and couplant each time.
- Measure under a consistent operating state (speed, load, temperature). Many acoustic features change with operating conditions.
- Establish a baseline for each measurement point. Absolute levels are not comparable across different machines or sensors.
- Account for background noise from neighbouring equipment, particularly for airborne measurements. Use shielding cones, directional probes, or time-gating.
- Do not use ultrasound alone to declare a failure. Confirm with vibration, temperature, or oil results.

---

### Implementation in Python

The reference code below implements calculation tools for all three techniques: thermal correction and normalization, ISO 4406 coding and oil trending, and ultrasound features with a leak estimate and an anomaly detector. Numerical results depend on library versions, random seeds, and the assumptions embedded in the simplified models.

**Example**

```python
import numpy as np
from scipy import signal, stats
from scipy.integrate import trapezoid

rng = np.random.default_rng(1)

# ============================ 1. THERMOGRAPHY ============================
def true_temperature_C(t_app_C, emissivity, t_refl_C, tau=1.0, t_atm_C=20.0, n=4.0):
    """Broadband T^n approximation of the radiometric measurement equation.
    t_app_C is the apparent temperature read with emissivity set to 1.
    Real cameras use a calibrated band-limited function; use for estimation."""
    k = 273.15
    w_app = (t_app_C + k) ** n
    w_refl = (t_refl_C + k) ** n
    w_atm = (t_atm_C + k) ** n
    w_obj = (w_app - (1 - emissivity) * tau * w_refl - (1 - tau) * w_atm) / (emissivity * tau)
    return w_obj ** (1.0 / n) - k

def load_normalized_dt(dt_meas_K, i_meas, i_rated, exponent=2.0):
    return dt_meas_K * (i_rated / i_meas) ** exponent

def thermal_priority(dt_similar_K, t_abs_C=None, t_limit_C=None):
    """Illustrative priority scheme; replace with the criteria your site uses."""
    if t_abs_C is not None and t_limit_C is not None and t_abs_C >= t_limit_C:
        return "P1 - critical (absolute limit exceeded)"
    if dt_similar_K > 15: return "P1 - major discrepancy"
    if dt_similar_K >= 4: return "P2 - probable deficiency"
    if dt_similar_K >= 1: return "P3 - possible deficiency"
    return "P4 - normal"

def insulation_life_factor(extra_K, halving_K=10.0):
    """Rule-of-thumb relative insulation life for sustained overtemperature."""
    return 0.5 ** (extra_K / halving_K)

# ============================ 2. OIL ANALYSIS ============================
# Upper count limit (particles/mL) for ISO 4406 codes 1..28 (standard rounded boundaries)
ISO4406_UPPER = np.array([0.02, 0.04, 0.08, 0.16, 0.32, 0.64, 1.3, 2.5, 5, 10, 20, 40, 80,
                          160, 320, 640, 1300, 2500, 5000, 10000, 20000, 40000, 80000,
                          160000, 320000, 640000, 1300000, 2500000])

def iso4406_code(count_per_ml):
    if count_per_ml <= 0.01:
        return 0
    return int(np.searchsorted(ISO4406_UPPER, count_per_ml, side="left") + 1)

def iso_code(c4, c6, c14):
    return f"{iso4406_code(c4)}/{iso4406_code(c6)}/{iso4406_code(c14)}"

def viscosity_deviation_pct(v_meas, v_new):
    return 100.0 * (v_meas - v_new) / v_new

def wear_rate_per_100h(hours, ppm):
    slope, _ = np.polyfit(hours, ppm, 1)
    return 100.0 * slope

def statistical_limits(history, k_caution=2.0, k_critical=3.0):
    mu, sd = np.mean(history), np.std(history, ddof=1)
    return mu + k_caution * sd, mu + k_critical * sd

def steady_state_ppm(gen_mg_per_h, loss_kg_per_h, oil_mass_kg):
    return gen_mg_per_h / loss_kg_per_h, oil_mass_kg / loss_kg_per_h   # ppm, hours

# ============================ 3. ACOUSTICS ============================
def spl_db(p_rms_pa, p0=20e-6):
    return 20 * np.log10(p_rms_pa / p0)

def add_levels_db(levels_db):
    return 10 * np.log10(np.sum(10 ** (np.asarray(levels_db) / 10)))

def level_at_distance(L1_db, r1, r2):
    return L1_db - 20 * np.log10(r2 / r1)

def demod_features(x, fs, band):
    sos = signal.butter(4, band, btype="bandpass", fs=fs, output="sos")
    xb = signal.sosfiltfilt(sos, x)
    rms = np.sqrt(np.mean(xb ** 2))
    crest = np.max(np.abs(xb)) / rms
    kurt = stats.kurtosis(xb, fisher=False)
    env = np.abs(signal.hilbert(xb))
    return rms, crest, kurt, env

def envelope_spectrum(env, fs):
    e = env - env.mean()
    w = np.hanning(e.size)
    E = 2 * np.abs(np.fft.rfft(e * w)) / np.sum(w)
    return np.fft.rfftfreq(e.size, 1 / fs), E

def db_rise(rms_now, rms_base):
    return 20 * np.log10(rms_now / rms_base)

def choked_leak_flow_Ls(d_mm, p_gauge_bar, cd=0.65, T0=293.15, gamma=1.4, R=287.0):
    A = np.pi * (d_mm * 1e-3 / 2) ** 2
    p0 = (p_gauge_bar + 1.01325) * 1e5
    mdot = cd * A * p0 * np.sqrt(gamma / (R * T0)) \
           * (2 / (gamma + 1)) ** ((gamma + 1) / (2 * (gamma - 1)))
    rho_free = 101325.0 / (R * 293.15)
    return 1000.0 * mdot / rho_free

def band_log_energies(x, fs, edges):
    f, P = signal.welch(x, fs, nperseg=4096)
    out = []
    for lo, hi in edges:
        m = (f >= lo) & (f < hi)
        out.append(np.log10(trapezoid(P[m], f[m]) + 1e-20))
    return np.array(out)

class MahalanobisDetector:
    def fit(self, X, reg=1e-6):
        self.mu = X.mean(axis=0)
        cov = np.cov(X, rowvar=False) + reg * np.eye(X.shape[1])
        self.P = np.linalg.inv(cov)
        return self
    def score(self, x):
        d = x - self.mu
        return float(np.sqrt(d @ self.P @ d))

# ============================ 4. FUSION ============================
def linear_score(x, ok, limit):
    return float(np.clip((x - ok) / (limit - ok), 0.0, 1.0))

def fused_health(scores, weights, p=4):
    keys = list(scores)
    s = np.array([scores[k] for k in keys])
    w = np.array([weights[k] for k in keys], float)
    agg = (np.sum(w / w.sum() * s ** p)) ** (1.0 / p)
    return 100.0 * (1.0 - agg)

# ============================ DEMONSTRATION ============================
# --- Thermography
print("true T (C):", round(true_temperature_C(80, 0.70, 20), 1))
for m in (2.0, 1.6):
    dtn = load_normalized_dt(12, 0.6, 1.0, m)
    print(f"normalized dT (m={m}): {dtn:.1f} K ->", thermal_priority(dtn))
print("insulation life factor at +15 K:", round(insulation_life_factor(15), 3))

# --- Oil
print("ISO 4406:", iso_code(3000, 1000, 100))
print("viscosity deviation %:", round(viscosity_deviation_pct(51.8, 46.0), 1))
hours = np.array([0, 250, 500, 750, 1000]); fe = np.array([8, 10, 13, 19, 28])
print("Fe rate ppm/100h:", round(wear_rate_per_100h(hours, fe), 2))
print("fleet limits (caution, critical):",
      np.round(statistical_limits([6, 8, 7, 9, 10, 8, 7, 9, 11, 8]), 1))
print("steady-state ppm, tau h:", steady_state_ppm(2.0, 0.05, 200.0))

# --- Acoustics
print("SPL dB:", round(spl_db(0.2), 1), "| 85+85 dB ->", round(add_levels_db([85, 85]), 1),
      "| 1 m -> 4 m:", round(level_at_distance(85, 1, 4), 1))
print("leak L/s (1 mm, 7 bar g):", round(choked_leak_flow_Ls(1.0, 7.0), 2))

fs = 192_000; T = 1.0; t = np.arange(0, T, 1 / fs)
def ultrasonic_signal(defect):
    x = 0.01 * rng.standard_normal(t.size)
    if defect:
        tau = np.arange(0, 0.002, 1 / fs)
        h = np.exp(-8000 * tau) * np.sin(2 * np.pi * 40_000 * tau)
        imp = np.zeros_like(t)
        idx = np.round(np.arange(0.001, T, 1 / 107.4) * fs).astype(int)
        imp[idx[idx < t.size]] = 1.0
        x += 0.15 * signal.fftconvolve(imp, h)[: t.size]
    return x

band = (36_000, 44_000)
rms0, cf0, k0, _ = demod_features(ultrasonic_signal(False), fs, band)
rms1, cf1, k1, env1 = demod_features(ultrasonic_signal(True), fs, band)
print(f"healthy: crest={cf0:.1f}, kurt={k0:.1f} | defect: crest={cf1:.1f}, kurt={k1:.1f}")
print("dB rise vs baseline:", round(db_rise(rms1, rms0), 1))
fe_, E = envelope_spectrum(env1, fs)
sel = (fe_ > 20) & (fe_ < 400)
print("envelope peak (Hz):", round(float(fe_[sel][np.argmax(E[sel])]), 1))

fs_a = 48_000; t_a = np.arange(0, 1.0, 1 / fs_a)
edges = [(20, 1000), (1000, 3000), (3000, 6000), (6000, 12000), (12000, 20000)]
def sound_frame(anom=False):
    x = np.sin(2 * np.pi * 2000 * t_a) * (1 + 0.05 * rng.standard_normal()) \
        + 0.2 * rng.standard_normal(t_a.size)
    if anom:
        x += 0.3 * np.sin(2 * np.pi * 6500 * t_a)
    return band_log_energies(x, fs_a, edges)
Xh = np.array([sound_frame() for _ in range(60)])
det = MahalanobisDetector().fit(Xh)
print("healthy max score:", round(max(det.score(x) for x in Xh), 1),
      "| anomalous score:", round(det.score(sound_frame(True)), 1))

# --- Fusion
scores = {"thermal": 0.3, "oil": 0.5, "ultrasound": 0.4}
print("fused HI:", round(fused_health(scores, {"thermal": 1, "oil": 1, "ultrasound": 1}), 1))
```

**Output**

Exact digits vary with library versions and random seeds. Expected results:

- Corrected object temperature of about $98.4\,°\text{C}$ for the emissivity example.
- Normalized temperature rise of about $33\,\text{K}$ ($m=2$) and $27\,\text{K}$ ($m=1.6$), both classified as P1 under the illustrative scheme. The insulation life factor at $+15\,\text{K}$ is about $0.35$.
- ISO 4406 code `19/17/14` for counts of 3000, 1000, and 100 particles per mL. The viscosity deviation is about $+12.6\%$. The iron wear rate is about $2.0\,\text{ppm}$ per 100 h, and the fleet-based limits are about $11.3$ (caution) and $12.8\,\text{ppm}$ (critical). The steady-state concentration is $40\,\text{ppm}$ with a time constant of $4000\,\text{h}$.
- $80\,\text{dB}$ for $0.2\,\text{Pa}$, $88\,\text{dB}$ for two $85\,\text{dB}$ sources, and $73\,\text{dB}$ at four times the distance. The leak estimate is about $0.8\,\text{L/s}$.
- For the synthetic bearing signal: higher crest factor and kurtosis than the healthy case, a band-level rise on the order of $10\,\text{dB}$, and an envelope peak near $107\,\text{Hz}$ (the repetition rate used to generate the impacts).
- The Mahalanobis score for the anomalous sound frame is far above the maximum score seen in the healthy training frames.
- A fused health index of about $58$ for the three input scores.

---

### Data Fusion and Health Assessment

#### Mapping Technique Outputs to Common Scores

To combine heterogeneous results, map each indicator $x_i$ to a deterioration score on a common 0 to 1 scale between an "OK" value and a "limit" value:

$$s_i=\min\!\left(1,\max\!\left(0,\frac{x_i-x_{ok,i}}{x_{lim,i}-x_{ok,i}}\right)\right)$$

Then aggregate with a weighted power mean:

$$HI=100\left(1-\Big(\sum_i\tilde w_i\,s_i^{\,p}\Big)^{1/p}\right)$$

where $\tilde w_i$ are weights that sum to one. A larger exponent $p$ (about 3 to 6) makes the result respond to the worst indicator. Weights and exponents are tuned using failure history, and the resulting index is a ranking aid, not a physical quantity.

#### Evidence Corroboration Rules

| Evidence | Combined interpretation | Action |
| --- | --- | --- |
| Ultrasound dB rise only | Possible early friction or lubrication issue | Check lubrication, resample, trend |
| Ultrasound rise with oil wear metals rising | Confirmed bearing or gear wear | Increase monitoring, plan repair |
| Hot bearing housing with ultrasound rise | Advanced bearing distress or lubrication failure | Inspect promptly |
| Hot connection (thermography) with no other evidence | Electrical contact fault | Repair at next safe opportunity per priority |
| Oil water above limit and bearing noise rising | Corrosion and lubricant film failure risk | Fix ingress, change oil, inspect |
| Oil ferrous debris rising with normal temperature | Wear in progress, early stage | Trend, correlate with vibration |

#### Industry 4.0 Integration

```mermaid
flowchart LR
    subgraph Sensing["Sensing"]
        T["Fixed thermal camera"]
        O["Inline oil sensors + lab samples"]
        A["Ultrasound / AE / microphone arrays"]
        P["PLC: speed, load, temperature"]
    end
    subgraph Edge["Edge analytics"]
        T --> TE["ROI temperatures, deltas, load normalization"]
        O --> OE["ISO code, moisture, viscosity, debris counts"]
        A --> AE["dB level, crest, kurtosis, envelope peaks"]
        P --> CTX["Operating regime tags"]
    end
    subgraph Platform["Platform"]
        TE --> DB["Time-series DB + event store + image / waveform store"]
        OE --> DB
        AE --> DB
        CTX --> DB
        DB --> FUS["Feature fusion + health index"]
        DB --> TWIN["Digital twin / thermal and wear models"]
    end
    subgraph Action["Action"]
        FUS --> RUL["Trend + remaining useful life"]
        TWIN --> RUL
        RUL --> CMMS["CMMS / EAM work order"]
        FUS --> DASH["Dashboards and alarms"]
    end
```

Design principles:

- **Metadata completeness.** Thermal records need emissivity, reflected temperature, distance, humidity, and camera calibration. Oil records need sample ID, point, hours since change and top-up, and test method. Acoustic records need sensor type, sensitivity, band, mounting location, and gain.
- **Regime-aware baselines.** Compare features within the same speed, load, and temperature regime.
- **Edge feature extraction.** Send features at a high rate and raw images or waveforms on events or at scheduled intervals.
- **Interoperability.** Use standard industrial protocols (OPC UA, MQTT with a defined payload schema) and the ISO 13374 / OSA-CBM layered functional model for data flow from acquisition to advisory generation. Laboratory results enter through a laboratory information system or file/API integration and need a unique sample identifier linking them to the asset.
- **Cybersecurity.** Authenticate and encrypt sensor and camera links, segment OT networks, and control access to image data, which can reveal sensitive plant layout.

**Example**: A combined payload published over MQTT:

```json
{
  "asset_id": "gbx-G12",
  "timestamp": "2026-10-24T08:15:00Z",
  "operating_state": { "speed_rpm": 1480, "load_pct": 78, "regime": "high_load" },
  "thermography": {
    "roi": "input-bearing-housing",
    "t_max_c": 71.8,
    "dt_vs_similar_k": 6.2,
    "emissivity": 0.95,
    "reflected_c": 22.0,
    "priority": "P2"
  },
  "oil": {
    "sample_id": "S-2026-10-1187",
    "iso4406": "19/17/14",
    "water_rel_sat_pct": 28,
    "viscosity_dev_pct": 4.1,
    "fe_ppm": 28,
    "fe_rate_ppm_per_100h": 2.0
  },
  "ultrasound": {
    "band_hz": [36000, 44000],
    "level_db_rise": 9.5,
    "crest_factor": 6.1,
    "env_peak_hz": 107.4
  },
  "health_index": 57.7,
  "image_ref": "s3://cm-thermal/gbx-G12/2026-10-24T08-15-00Z.rjpg"
}
```

---

### Best Practices and Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Thermography at low load | Faults are underestimated or missed | Inspect at high steady load and normalize |
| Wrong emissivity, ignoring reflections | Large temperature errors | Use known-emissivity patches, change viewing angle, document settings |
| Reading a hot spot on a shiny metal | False hot or cold readings | Inspect at coated or insulated points |
| Inconsistent oil sampling point or method | Noisy or misleading trends | Fixed sampling valves, written procedure, flushing |
| Ignoring top-ups and oil changes in trend analysis | Wrong wear rate | Normalize by hours and log makeup volumes |
| Relying only on ppm elemental results | Large particles go undetected | Add particle counting, ferrous density, and ferrography |
| Comparing particle counts from different methods | False alarms | Use consistent method and unit conventions |
| Contaminating samples | False contamination and wear findings | Clean bottles, clean sampling hardware |
| Ultrasound without baselines | Meaningless dB readings | Record baselines per bearing and sensor |
| Over-greasing during ultrasound-guided lubrication | Increased friction and heat | Apply grease in small steps and monitor level |
| Acoustic sensors poorly mounted | Attenuated and inconsistent signals | Rigid mounting, consistent couplant and location |
| Treating the health index as a physical measure | Overconfidence | Calibrate against failure history and report uncertainty |
| Using a technique outside its strength | Missed or late detection | Use the fault-technique matrix and combine methods |

**Workflow Checklist**

1. List the failure modes of the asset and choose the techniques that detect them early.
2. Set up baselines in a known-good state for each technique and operating regime.
3. Define measurement procedures (sample points, camera settings, sensor locations) and frequencies by criticality.
4. Define limits and priority criteria from standards, manufacturer data, and site experience.
5. Automate feature extraction at the edge and tag data with context.
6. Fuse the evidence and define actions for each combined state.
7. Verify findings against teardown or inspection results and refine limits.
8. Qualify personnel to recognized competence schemes. ISO 18436-7:2014 sets out qualification and assessment requirements for thermography personnel, with a three-category classification program, and the 2008 edition has been withdrawn. [iteh](https://iteh.es/catalog/tc/iso/89f21d1a-ac0f-4999-a4bf-49b38a2ba6d3/iso-tc-108-sc-5-wg-11)[evs](https://www.evs.ee/en/iso-18436-7-2008)

**Conclusion**

Thermography, oil analysis, and acoustic monitoring extend condition monitoring beyond vibration by sensing heat, material, and high-frequency energy. Thermography finds electrical and frictional heat patterns when procedures control emissivity, reflections, and load. Oil analysis characterizes lubricant health, contamination, and wear, and depends on consistent sampling and trend analysis. Ultrasound and acoustic emission detect friction, leaks, discharges, and early bearing distress. Each has distinct strengths, limits, and detection windows. Combined through edge analytics, regime-aware baselines, and fusion models, they provide earlier, better-corroborated warnings and support prioritized, planned maintenance. Limits, thresholds, and behaviors in this material are illustrative and should be validated for each machine, sensor chain, and applicable standard edition.

**Related Topics**

- Motor current signature analysis and electrical fault detection
- Online wear debris sensing and oil condition sensors
- Lubrication management: grease analysis, lubricant selection, and contamination control programs
- Ferrography and particle morphology classification with computer vision
- Acoustic emission source location and crack monitoring of pressure equipment
- Acoustic cameras, beamforming, and machine-sound anomaly detection with deep learning
- Infrared windows, fixed thermography installations, and radiometric data pipelines
- Multi-sensor data fusion and health indices for prognostics
- OPC UA, MQTT Sparkplug B, and MIMOSA OSA-CBM for condition monitoring data exchange
- Condition-based maintenance planning and CMMS integration