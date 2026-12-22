## Drive Installation, Harmonics, and Cable Length Issues


A variable frequency drive (VFD) rectifies AC line voltage onto a DC bus and uses an IGBT inverter with pulse-width modulation (PWM) to synthesize variable-frequency, variable-voltage output for an AC motor. This architecture creates three groups of installation issues:

- **Line side.** The diode rectifier draws non-sinusoidal (harmonic) current that distorts the supply voltage and heats transformers, generators, and cables.
- **Motor side.** Fast PWM edges travel down the motor cable as a transmission-line wave and reflect at the motor. This causes voltage overshoot, capacitive charging current, motor insulation stress, and bearing currents, all of which depend on cable length.
- **Around the drive.** Heat, altitude, enclosure design, grounding, and electromagnetic compatibility (EMC) practice determine whether the drive and the nearby PLC hardware run reliably.

Ratings, derating factors, cable length limits, terminal names, and filter behavior vary by manufacturer, model, and firmware, and code requirements vary by jurisdiction and edition. Verify specific values against the drive documentation, the motor data, and the applicable codes.

### Problem Map

| Domain | Root Cause | Typical Symptoms | Main Countermeasures |
| --- | --- | --- | --- |
| Input harmonics | Diode rectifier draws pulsed current | Transformer or generator heating, voltage distortion, capacitor bank failures, nuisance trips of other equipment | Line or DC reactors, multi-pulse or active front end, active harmonic filters, system study |
| Reflected waves | Fast edges plus cable and motor impedance mismatch | Motor winding failures, partial discharge, overvoltage trips | Inverter-duty motors, output reactors, dv/dt or sine filters, shorter cables |
| Charging current | Cable capacitance charged on every switching edge | Overcurrent or ground-fault trips, drive derating, warm cables | Lower carrier frequency, output filters, length limits |
| Common-mode and bearing currents | High-frequency common-mode voltage through stray capacitances | Bearing fluting, motor noise, EMI | Shielded cable with 360° bonding, shaft grounding, insulated bearings, common-mode chokes |
| Thermal | Drive losses (about 2% to 3% of rating) plus poor cooling | Overtemperature trips, shortened capacitor and fan life | Enclosure cooling design, derating, clearances |
| EMC and grounding | High dv/dt and high-frequency currents | Noisy analog signals, network errors, RCD trips | Segregation, shielded cables, bonding, correct filter configuration |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 380" width="960" height="380" role="img" aria-label="Drive Power Path with Mitigation Options (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Drive Power Path with Mitigation Options (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<rect x="20" y="130" width="110" height="80" rx="6" fill-opacity="0.08" />
<rect x="170" y="130" width="130" height="80" rx="6" fill-opacity="0.16" />
<rect x="340" y="130" width="170" height="80" rx="6" fill-opacity="0.08" />
<rect x="550" y="130" width="130" height="80" rx="6" fill-opacity="0.16" />
<rect x="800" y="130" width="140" height="80" rx="6" fill-opacity="0.08" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="20" y="130" width="110" height="80" rx="6" />
<rect x="170" y="130" width="130" height="80" rx="6" />
<rect x="340" y="130" width="170" height="80" rx="6" />
<rect x="550" y="130" width="130" height="80" rx="6" />
<rect x="800" y="130" width="140" height="80" rx="6" />
<line x1="130" y1="170" x2="168" y2="170" marker-end="url(#dp1)" />
<line x1="300" y1="170" x2="338" y2="170" marker-end="url(#dp1)" />
<line x1="510" y1="170" x2="548" y2="170" marker-end="url(#dp1)" />
<line x1="680" y1="170" x2="798" y2="170" stroke-width="3" marker-end="url(#dp1)" />
<path d="M20,114 L20,106 L510,106 L510,114" />
<path d="M550,114 L550,106 L940,106 L940,114" />
<line x1="75" y1="210" x2="75" y2="290" stroke-dasharray="6 4" />
<line x1="425" y1="210" x2="425" y2="290" stroke-dasharray="6 4" />
<line x1="870" y1="210" x2="870" y2="290" stroke-dasharray="6 4" />
<line x1="75" y1="290" x2="870" y2="290" stroke-dasharray="6 4" />
</g>
<g fill="currentColor" stroke="none" text-anchor="middle">
<text x="480" y="26" font-size="16" font-weight="bold">Drive Power Path with Mitigation Options (svg_diagram)</text>
<text x="265" y="96" font-size="11">Input side: harmonic current, source impedance, resonance</text>
<text x="745" y="96" font-size="11">Output side: dv/dt, reflected waves, charging and bearing currents</text>
<text x="75" y="158" font-weight="bold">Supply</text>
<text x="75" y="174">Transformer</text>
<text x="75" y="190">PCC</text>
<text x="235" y="158" font-weight="bold">Input mitigation</text>
<text x="235" y="174" font-size="11">Line reactor, filter,</text>
<text x="235" y="190" font-size="11">multi-pulse, AFE</text>
<text x="425" y="158" font-weight="bold">VFD</text>
<text x="425" y="174" font-size="11">Diode rectifier + DC bus</text>
<text x="425" y="190" font-size="11">IGBT inverter (PWM)</text>
<text x="615" y="158" font-weight="bold">Output mitigation</text>
<text x="615" y="174" font-size="11">Reactor, dv/dt filter,</text>
<text x="615" y="190" font-size="11">sine wave filter</text>
<text x="740" y="156" font-size="11">Shielded VFD cable</text>
<text x="740" y="194" font-size="11">360° bonding</text>
<text x="870" y="158" font-weight="bold">Motor</text>
<text x="870" y="174" font-size="11">Insulation, bearings</text>
<text x="870" y="190" font-size="11">(stress points)</text>
<text x="480" y="314" font-size="11">PE and high-frequency bonding: drive, output filter, cable shield, and motor frame share a low-impedance reference</text>
<text x="480" y="340" font-size="11">Dashed lines = protective earth and HF bond path. Darker boxes = optional mitigation stages</text>
</g>
</svg>

**Key Points**

- Input-side issues (harmonics) and output-side issues (reflected waves, cable length) have different causes, different standards, and different mitigation devices. A line reactor does nothing for reflected waves, and a dv/dt filter does nothing for supply harmonics.
- Both sides share the same grounding and EMC foundation.
- The point of common coupling (PCC) is the point where the plant connects to the utility or to other customers' loads. Harmonic limits are normally evaluated there, not at each drive's terminals.

### Physical Installation

#### Environment and Enclosure

| Parameter | Typical Requirement | Notes |
| --- | --- | --- |
| Ambient temperature | About 0 °C to 40 °C at full rating, up to about 50 °C with derating | Measure air at the drive intake, not room air |
| Humidity | Non-condensing, commonly up to 95% | Condensation heaters in cold or damp sites |
| Altitude | Full rating up to about 1000 m | Derating above this, plus insulation limits at higher altitude |
| Contamination | Dust, oil mist, corrosive gases | Select enclosure rating and board coating accordingly |
| Vibration and shock | Per drive specification | Use mounting plates and avoid mounting on vibrating structures |
| Enclosure | NEMA Type 1, 12, 4, or IP20, IP54, IP66 | Open-chassis drives need an enclosure suited to the site |

[Inference] The figures above are representative ranges, not guarantees. Each manufacturer states its own limits.

Environmental guidance:

- **Conductive dust and corrosive atmospheres.** Use conformal-coated boards and a clean, filtered, or sealed enclosure.
- **Condensation.** Keep the drive energized or use heaters so that the drive does not cool below the dew point.
- **Direct sunlight and nearby heat sources.** These add to enclosure temperature. Shade outdoor cabinets.

#### Heat Dissipation and Cooling

Drive losses are typically about 2% to 3% of rated power at full load, plus control power and fan losses [Inference]. Every watt dissipated inside a sealed enclosure must be removed.

The airflow needed to carry away a heat load with an allowed temperature rise $\Delta T$ follows from $Q = P/(\rho c_p \Delta T)$:

$$Q_{air} \approx \frac{3.0\,P_{loss}}{\Delta T}$$

where $Q_{air}$ is in m³/h, $P_{loss}$ is in watts, and $\Delta T$ is in kelvin. In imperial units, $Q_{CFM} \approx 3.16\,P_{loss}/\Delta T_{°F}$.

A sealed steel enclosure also loses heat through its walls:

$$P_{wall} = k\,A\,\Delta T$$

where $k$ is about 5.5 W/(m²·K) for painted sheet steel in still air, $A$ is the effective radiating surface area in m², and $\Delta T$ is the internal-to-ambient rise in kelvin.

**Example**

Two 30 kW drives are installed in one enclosure. Each dissipates about 800 W, and the other equipment adds 200 W. The ambient temperature is 35 °C and the maximum allowed internal temperature is 45 °C, so $\Delta T = 10$ K. The effective wall area is 2.5 m².

- Total heat: $P_{loss} = 2(800) + 200 = 1800$ W
- Forced ventilation: $Q_{air} = 3.0 \times 1800 / 10 = 540$ m³/h, with extra margin for filter pressure drop
- Wall dissipation: $P_{wall} = 5.5 \times 2.5 \times 10 = 137.5$ W
- Cooling required for a sealed enclosure: $1800 - 137.5 = 1662.5$ W

**Output**

| Approach | Result |
| --- | --- |
| Filtered fan with outside air | About 540 m³/h plus margin, usable only because ambient is well below the 45 °C limit |
| Sealed enclosure with air conditioner | About 1.7 kW (about 5,700 BTU/h) of cooling capacity |
| Through-the-wall (heatsink outside) mounting, if the drive supports it | Reduces heat released inside the enclosure substantially, so a smaller cooling system may suffice |

**Key Points**

- Fan and filter ventilation works only when the outside air is cooler than the allowed internal temperature and is clean enough.
- Clogged filters are a leading cause of seasonal overtemperature trips. Schedule filter service.
- Do not install heat-producing equipment such as braking resistors or transformers directly beneath a drive.

#### Derating

Drives are rated for specified conditions. Operating beyond them requires derating (reducing available output current).

| Condition | Typical Effect | Notes |
| --- | --- | --- |
| Ambient above reference (often 40 °C) | Rated current reduced by roughly 1% to 2.5% per °C | Vendor specific |
| Altitude above about 1000 m | Rated current reduced by roughly 1% per 100 m | Voltage and insulation limits apply at higher altitude |
| Higher switching (carrier) frequency | Lower rated current | Heat from switching losses rises with frequency |
| Low output frequency at high load | Potential current limitation | Rectifier and inverter thermal cycling |
| Duty rating (normal duty versus heavy duty) | Different overload capacity and current ratings | Select by motor full-load current and load type, not by horsepower alone |

[Inference] The percentages are representative. Use the manufacturer's derating curves.

#### Mounting, Clearances, and Layout

- **Orientation.** Mount vertically on a flat, rigid, conductive backplate, because the drive's cooling airflow and EMC grounding both depend on this.
- **Clearances.** Provide the specified space above and below (commonly on the order of 100 mm to 200 mm) and beside the drive. Some drives allow side-by-side mounting.
- **Airflow path.** Do not block vents with wiring duct, and keep hot exhaust air from feeding other equipment's intake.
- **Zoning.** Separate the power zone (drives, reactors, filters, contactors) from the control zone (PLC, I/O, network switches, 24 VDC supply). Keep them on different parts of the backplate or in different enclosures.
- **Wireways.** Use separate wireways for power wiring and for control and network wiring. Cross at 90° when crossing is unavoidable.
- **Reactors and filters.** Mount them close to the drive, with their own cooling clearances, because they dissipate heat and radiate magnetic fields.
- **Panel entry.** Terminate cable shields at the entry plate or gland with a 360° bond to the backplate.

#### Storage and Pre-Commissioning

DC bus electrolytic capacitors can degrade if a drive is stored unpowered for a long period (often one to two years or more). Manufacturers publish capacitor reforming procedures, which typically energize the drive gradually before first use. Follow the vendor instructions.

### Power Wiring and Protection

#### Line-Side Protection and Conductor Sizing

- **Protective device.** Use the fuses or circuit breaker type and rating the drive manual specifies. Drives are tested and listed with specific devices, and the manual states the short-circuit current rating (SCCR).
- **Disconnect.** Install a lockable disconnect within sight of the drive where code requires.
- **Conductor sizing.** In North America, the NEC (NFPA 70) requires conductors feeding power conversion equipment to be sized for at least 125% of the drive's rated input current. Output conductors are sized for at least 125% of the motor's full-load current. Temperature, conduit fill, and grouping derating also apply. Confirm in the code edition in force.
- **Input contactor.** An upstream contactor should not be cycled frequently to start and stop the motor, because the drive's DC bus pre-charge circuit is not designed for it. Command start and stop through the drive's control inputs or fieldbus instead. [Inference] Many manufacturers limit input power cycling to a small number of cycles per hour. Check the manual.

**Example**

A drive has a rated input current of 42 A and drives a motor with a full-load current of 40 A.

- Line-side conductor ampacity (minimum): $1.25 \times 42 = 52.5$ A
- Motor-side conductor ampacity (minimum): $1.25 \times 40 = 50$ A

**Output**

Select conductors whose corrected ampacity (after temperature and grouping factors) meets or exceeds 52.5 A on the line side and 50 A on the motor side, then check voltage drop and the termination temperature rating.

#### Supply Conditions

| Condition | Effect on Drives | Practice |
| --- | --- | --- |
| Voltage unbalance | Disproportionately large input current unbalance, higher rectifier stress | Correct unbalance at the source, add line reactors, observe the manufacturer's limit (often about 2% to 3%) |
| Voltage sags and dips | Undervoltage trips, ride-through behavior | Configure ride-through or kinetic buffering where offered |
| Transients and surges | Rectifier and DC bus stress | Line reactors, surge protective devices (SPDs) |
| IT (ungrounded) or corner-grounded systems | Internal EMC filter and surge components can reference ground | Disconnect internal filter or varistor components as the manual instructs |
| Power factor correction capacitors | Resonance with drive harmonics | Do not connect capacitors at the drive input, and use detuned (reactor-protected) capacitor banks elsewhere |
| Generator supply | High source impedance amplifies voltage distortion | Oversize the generator and check harmonic loading |

Voltage unbalance is commonly computed as:

$$\%\,\text{unbalance} = \frac{\max\left|V_{ph}-V_{avg}\right|}{V_{avg}}\times 100$$

#### Motor-Side Wiring Practice

- **No capacitors or surge absorbers** on the drive output, because the drive's inverter can be damaged by their charging current. Use only filters designed for drive output.
- **Output contactors.** Opening a contactor while the drive is outputting can damage the inverter. If a contactor is needed (for motor isolation or bypass), interlock it so it opens only after the drive output is inhibited, and closes before the drive is enabled. Many drives provide a status output or a function for this.
- **Bypass.** A bypass contactor arrangement must be mechanically and electrically interlocked so that the drive output and the line supply can never be connected to the motor simultaneously.
- **Multiple motors on one drive.** Total cable length is the sum of all parallel branches. Each motor needs its own overload protection, because the drive monitors only the combined current.
- **Overload protection.** Many drives include an electronic motor thermal model. Where it is not available or not listed for the application, use external overload devices or motor-embedded thermistors.

#### Cable Selection and Routing

| Cable Attribute | Recommendation | Reason |
| --- | --- | --- |
| Construction | Symmetrical, shielded, three phase conductors plus three symmetrically placed ground conductors | Lower common-mode impedance and better high-frequency return path than a single ground conductor |
| Insulation | XLPE or equivalent, rated at least 1000 V for 480 V to 600 V class drives | Withstands reflected-wave peaks and partial discharge better than 600 V PVC |
| Shield | Copper braid or foil with drain, continuous coverage | EMC containment, common-mode current return |
| Capacitance | Low capacitance per meter where cables are long | Less charging current |
| Armor | Continuous corrugated aluminum armor is acceptable as a shield where the manufacturer allows | Provides both mechanical and EMC function |
| Conduit | Rigid or EMT with continuous bonding if unshielded cable is allowed | Conduit forms a partial shield only if bonded at every joint and end |

Routing rules (typical guidance, vendor specific):

- Keep motor cables at least 200 mm to 300 mm (8 in to 12 in) from signal and network cables, and cross them at 90°.
- Do not run motor cables in a shared raceway with PLC I/O, encoder, or network cables.
- Keep motor cables from different drives separated unless the manufacturer permits grouping of shielded cables.
- Keep motor cables as short and direct as practical.
- Avoid unnecessary bends, loops, and excess cable coiled up, because coils add inductance.

### Grounding, Bonding, and EMC

#### Two Grounding Functions

Drive grounding serves two different purposes:

1. **Protective earth (PE).** A low-resistance fault path that lets protective devices clear a ground fault and keeps exposed metal safe.
2. **High-frequency (HF) bonding.** A low-impedance path for the fast common-mode current produced by PWM edges. This path must return the current to the drive through a controlled route (the cable shield and bonded metalwork) instead of through signal grounds and building steel.

A long single-wire PE has high impedance at hundreds of kilohertz to megahertz, so it is effective for safety but poor for EMC. The shield and the symmetrical ground conductors provide the HF path.

**Key Points**

- Terminate the motor cable shield 360° at both ends (drive entry plate and motor terminal box) with EMC glands or clamps. "Pigtail" shield connections lose most of their HF effectiveness.
- Bond the motor frame to the machine structure and to the PE system. Add HF bonding straps where the frame is isolated by paint or mounts.
- Bond the drive backplate, filter, reactor, and enclosure together with short, wide connections.
- Do not use the shield as the only protective earth conductor unless the cable and standard explicitly allow it.

#### Leakage Current and Residual Current Devices

EMC filters and cable capacitance divert high-frequency current to earth. This **leakage current** (also called touch or earth leakage current) can range from a few milliamps to hundreds of milliamps in larger drives with long cables.

- IEC 61800-5-1 sets requirements when touch current exceeds thresholds (3.5 mA AC and 10 mA DC are the usual trigger levels). Typical requirements include a fixed (non-plug) connection and enhanced protective earth conductor arrangements (larger cross section, dual conductors, or monitoring).
- Residual current devices (RCDs) in front of drives should be Type B (or B+) because drive faults can produce smooth DC leakage and high-frequency components that Type A devices do not detect or tolerate. Set the sensitivity and time delay to avoid nuisance trips.
- Leakage grows with cable length, switching frequency, and the use of the internal EMC filter.

#### EMC Standard Categories

IEC 61800-3 classifies drive systems by intended environment. The first environment includes residential premises and areas connected directly to a low-voltage public network. The second environment covers industrial locations with their own transformer.

| Category | Intended Use | Typical Implication |
| --- | --- | --- |
| C1 | First environment, unrestricted distribution | Strictest emission limits, usually needs a filter |
| C2 | First environment, restricted distribution, professional installation | EMC advisory notice, filter typically required |
| C3 | Second environment only | Limits relaxed relative to C1 and C2 |
| C4 | Second environment, high rating (about 1000 V and above, or about 400 A and above) or complex systems | EMC plan agreed for the installation |

[Inference] The category definitions above are a summary. Confirm the exact current definitions in the standard and the drive's declared category (which depends on filter configuration and maximum cable length).

**Internal EMC filter configuration.** Many drives include a screw, jumper, or parameter to disconnect the internal filter capacitors or surge components. Disconnection is usually required for IT or ungrounded systems, because the filter creates a path to ground. Disconnection often reduces EMC performance and may change the declared EMC category. Follow the manual.

#### Common-Mode Voltage and Bearing Currents

A two-level inverter produces a common-mode voltage (the average of the three phase voltages relative to the DC bus midpoint):

$$V_{cm} = \frac{V_a + V_b + V_c}{3}$$

It steps between $\pm V_{DC}/6$ and $\pm V_{DC}/2$ at the switching frequency. This voltage drives high-frequency current through the stray capacitances of the motor and cable to ground. Several bearing damage mechanisms result:

| Mechanism | Description | Mitigation |
| --- | --- | --- |
| Electrical discharge machining (EDM) current | Shaft voltage builds across the bearing oil film and discharges, pitting the race (fluting) | Shaft grounding ring, insulated bearing, common-mode choke |
| High-frequency circulating current | Common-mode flux induces a shaft-end-to-end current that flows through both bearings, typical in larger motors | Insulated bearing at one end (NDE) plus shaft grounding at the other |
| Rotor-to-ground current | Common-mode current returns through the bearing and the driven load to ground | Bond the motor and driven machine, low-impedance HF ground paths |

**Key Points**

- Shielded symmetrical cable with 360° bonding at both ends provides the most basic mitigation for all mechanisms.
- IEC 60034-25 and manufacturer guidance recommend bearing current mitigation for larger motors (commonly cited around IEC frame 315 and above, or roughly 100 kW and above) [Inference], but damage has been reported on smaller motors with long cables or high-dv/dt drives.
- Sine wave filters reduce dv/dt but do not eliminate all common-mode current. Common-mode chokes address the common-mode path specifically.
- Mitigation is cheaper to include at purchase (insulated bearings) than to retrofit.

### Input-Side Harmonics

#### How Drives Generate Harmonics

A diode-bridge rectifier conducts only when the AC line voltage exceeds the DC bus voltage, so it draws current in short pulses near the voltage peaks. Fourier analysis shows that the current contains the fundamental plus harmonics at integer multiples of the line frequency. For a rectifier with $p$ pulses, the characteristic harmonic orders are:

$$h = kp \pm 1, \qquad k = 1, 2, 3, \ldots$$

| Rectifier Type | Pulses $p$ | Characteristic Harmonics |
| --- | --- | --- |
| Six-pulse (standard three-phase bridge) | 6 | 5, 7, 11, 13, 17, 19, 23, 25, ... |
| Twelve-pulse | 12 | 11, 13, 23, 25, ... |
| Eighteen-pulse | 18 | 17, 19, 35, 37, ... |
| Twenty-four-pulse | 24 | 23, 25, 47, 49, ... |
| Active front end (AFE) | Controlled PWM | Switching-frequency components only, with low low-order harmonics |

For an ideal six-pulse rectifier with a perfectly smooth DC current, each harmonic has magnitude:

$$I_h = \frac{I_1}{h}$$

where $I_1$ is the fundamental current. The ideal total harmonic distortion of current is about 31%, which is lower than most real drives without reactors because real capacitor-input rectifiers draw peakier current.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="Ideal Six-Pulse Harmonic Spectrum (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Ideal Six-Pulse Harmonic Spectrum (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="1" stroke-opacity="0.2">
<line x1="60" y1="270" x2="600" y2="270" />
<line x1="60" y1="220" x2="600" y2="220" />
<line x1="60" y1="170" x2="600" y2="170" />
<line x1="60" y1="120" x2="600" y2="120" />
</g>
<g fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5">
<rect x="80" y="120" width="40" height="200" />
<rect x="144" y="177" width="40" height="143" />
<rect x="208" y="229" width="40" height="91" />
<rect x="272" y="243" width="40" height="77" />
<rect x="336" y="261" width="40" height="59" />
<rect x="400" y="267" width="40" height="53" />
<rect x="464" y="277" width="40" height="43" />
<rect x="528" y="280" width="40" height="40" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<line x1="60" y1="320" x2="600" y2="320" />
<line x1="60" y1="320" x2="60" y2="100" />
</g>
<g fill="currentColor" stroke="none" text-anchor="middle">
<text x="320" y="26" font-size="16" font-weight="bold">Ideal Six-Pulse Harmonic Spectrum (svg_diagram)</text>
<text x="100" y="114" font-size="11">20.0%</text>
<text x="164" y="171" font-size="11">14.3%</text>
<text x="228" y="223" font-size="11">9.1%</text>
<text x="292" y="237" font-size="11">7.7%</text>
<text x="356" y="255" font-size="11">5.9%</text>
<text x="420" y="261" font-size="11">5.3%</text>
<text x="484" y="271" font-size="11">4.3%</text>
<text x="548" y="274" font-size="11">4.0%</text>
<text x="100" y="340">5th</text>
<text x="164" y="340">7th</text>
<text x="228" y="340">11th</text>
<text x="292" y="340">13th</text>
<text x="356" y="340">17th</text>
<text x="420" y="340">19th</text>
<text x="484" y="340">23rd</text>
<text x="548" y="340">25th</text>
<text x="320" y="372">Harmonic order (ideal six-pulse rectifier, I_h = I_1 / h)</text>
<text x="320" y="392" font-size="11">Magnitudes in percent of fundamental current. Ideal THD is about 31%; real drives differ.</text>
</g>
<g fill="currentColor" stroke="none" text-anchor="end" font-size="11">
<text x="54" y="324">0</text>
<text x="54" y="274">5</text>
<text x="54" y="224">10</text>
<text x="54" y="174">15</text>
<text x="54" y="124">20</text>
</g>
</svg>

#### Distortion Metrics

**Total harmonic distortion of current** compares harmonic current with the fundamental of the same measurement:

$$THD_I = \frac{\sqrt{\sum_{h=2}^{\infty} I_h^2}}{I_1}\times 100\%$$

**Total demand distortion (TDD)** compares harmonic current with the maximum demand load current $I_L$ at the PCC, which is the quantity compared against IEEE 519 limits:

$$TDD = \frac{\sqrt{\sum_{h=2}^{\infty} I_h^2}}{I_L}\times 100\%$$

TDD is the preferred measure for compliance because THD can look very large at light load even when the absolute harmonic current is small.

**Power factor with harmonics.** True power factor is the product of the displacement power factor (DPF, the cosine of the angle between fundamental voltage and current) and a distortion factor:

$$PF = DPF \cdot \frac{1}{\sqrt{1 + THD_I^2}}$$

where $THD_I$ is expressed as a ratio. For $THD_I = 80\%$ and $DPF = 0.97$:

$$PF = \frac{0.97}{\sqrt{1 + 0.64}} = \frac{0.97}{1.281} \approx 0.757$$

A drive can therefore show a good DPF and still have a poor true power factor.

#### Why Harmonics Matter

| Effect | Mechanism |
| --- | --- |
| Transformer overheating | Harmonic currents increase eddy-current and stray losses, which rise roughly with the square of harmonic order |
| Voltage distortion | Harmonic current flowing through source impedance creates harmonic voltage drop |
| Generator and UPS stress | High source impedance causes large voltage distortion and can disturb regulator behavior |
| Capacitor bank failures | Capacitors can resonate with source inductance near a harmonic frequency |
| Nuisance trips of other equipment | Distorted voltage and zero-crossing shifts disturb sensitive loads |
| Metering and protection errors | Some meters and relays respond incorrectly to distorted waveforms |
| Increased cable and busbar losses | RMS current exceeds the fundamental current |

**Transformer K-factor.** The K-factor summarizes the heating effect of a current spectrum:

$$K = \frac{\sum_h I_h^2\, h^2}{\sum_h I_h^2}$$

where the sums include the fundamental ($h=1$). Standard K-rated transformers are available in steps (for example K-4, K-9, K-13, K-20). Select the next rating at or above the calculated value.

#### Voltage Distortion and Source Impedance

Harmonic current $I_h$ creates a harmonic voltage drop across the source reactance. Ignoring resistance and resonance:

$$V_h \approx h\,X_s\,I_h$$

where $X_s$ is the source reactance at the fundamental frequency (per phase) and $h$ is the harmonic order. The source reactance can be estimated from the short-circuit apparent power $S_{sc}$:

$$X_s \approx \frac{V_{LL}^2}{S_{sc}}, \qquad S_{sc} = \sqrt{3}\,V_{LL}\,I_{sc}$$

A stiff source (large $S_{sc}$, small $X_s$) produces less voltage distortion for the same harmonic current. The ratio $I_{sc}/I_L$ characterizes how stiff the source is relative to the load and sets which IEEE 519 current limits apply.

#### Resonance with Capacitor Banks

A power factor correction capacitor bank and the source inductance form a parallel resonant circuit as seen by the harmonic currents. The approximate resonant harmonic order is:

$$h_r \approx \sqrt{\frac{S_{sc}}{Q_c}}$$

where $Q_c$ is the capacitor bank reactive power rating, in the same units as $S_{sc}$. If $h_r$ falls near a characteristic harmonic (5, 7, 11, 13), harmonic currents are amplified and the capacitor bank or other equipment may fail.

**Example**

A 480 V bus has an available fault current of 20.9 kA and a 300 kVAR capacitor bank.

- $S_{sc} = \sqrt{3}\times 480 \times 20{,}900 \approx 17.4$ MVA
- $h_r = \sqrt{17{,}400/300} = \sqrt{58} \approx 7.6$

**Output**

The resonant order of about 7.6 lies close to the 7th harmonic that six-pulse drives produce, so this capacitor bank is at high risk. Corrective options are to use a detuned capacitor bank (series reactors that move the resonance below the 5th harmonic), to replace the bank with an active filter, or to resize it to move the resonance.

Detuned capacitor banks are specified by the reactor-to-capacitor reactance ratio $p$. The series tuning order is:

$$h_t = \sqrt{\frac{1}{p}}$$

Common values are $p = 7\%$ (tuning near the 3.8th harmonic) and $p = 5.67\%$ (tuning near the 4.2nd harmonic).

#### Standards and Limits

| Standard | Scope |
| --- | --- |
| IEEE 519 | Harmonic voltage and current limits at the PCC for systems of all sizes |
| IEC 61000-3-2 | Harmonic current emission limits for equipment up to 16 A per phase connected to the public low-voltage network |
| IEC 61000-3-12 | Harmonic limits for equipment above 16 A and up to 75 A per phase on the public low-voltage network |
| IEC 61000-2-4 | Compatibility levels for industrial plants (Class 3: about 10% voltage THD) |
| IEC 61000-4-7 | Measurement method for harmonics and interharmonics |
| IEC 61000-4-30 | Power quality measurement methods (Class A instruments) |
| IEEE 1566 | Performance of adjustable speed AC drives rated 375 kW and larger |

**IEEE 519 voltage limits at the PCC** (commonly cited values; verify the edition in force):

| Bus Voltage at PCC | Individual Harmonic | Total Harmonic Distortion (THD) |
| --- | --- | --- |
| 1 kV and below | 5.0% | 8.0% |
| Above 1 kV to 69 kV | 3.0% | 5.0% |
| Above 69 kV to 161 kV | 1.5% | 2.5% |

**IEEE 519 current limits for 120 V to 69 kV systems** (percent of $I_L$, odd harmonics; even harmonics are limited to 25% of these values):

| $I_{sc}/I_L$ | $h<11$ | $11\le h<17$ | $17\le h<23$ | $23\le h<35$ | $35\le h$ | TDD |
| --- | --- | --- | --- | --- | --- | --- |
| Below 20 | 4.0 | 2.0 | 1.5 | 0.6 | 0.3 | 5.0 |
| 20 to below 50 | 7.0 | 3.5 | 2.5 | 1.0 | 0.5 | 8.0 |
| 50 to below 100 | 10.0 | 4.5 | 4.0 | 1.5 | 0.7 | 12.0 |
| 100 to below 1000 | 12.0 | 5.5 | 5.0 | 2.0 | 1.0 | 15.0 |
| 1000 and above | 15.0 | 7.0 | 6.0 | 2.5 | 1.4 | 20.0 |

**Key Points**

- IEEE 519 is a system-level recommended practice, applied at the PCC. It is not a drive product certification. Utility agreements, contracts, or local rules may impose specific limits.
- The limits are evaluated over defined measurement periods, and the method changed between editions. Check the edition in force.
- Compliance is the responsibility of the facility owner and designer in coordination with the utility.

#### Worked Example: Harmonic Compliance Check

A plant is fed by a 1000 kVA, 480 V transformer with 5.75% impedance. The PCC is assumed to be the 480 V bus. The maximum demand load current at the PCC is $I_L = 600$ A. A group of six-pulse drives with line reactors draws a fundamental current of 300 A and the harmonic currents below.

- Available fault current: $I_{sc} \approx 1203/0.0575 \approx 20.9$ kA, so $I_{sc}/I_L \approx 34.8$ (the "20 to below 50" row, with a TDD limit of 8% and individual limits of 7.0%, 3.5%, ...)
- Source reactance: $X_s = 480^2/17.39\text{ MVA} \approx 0.01325\ \Omega$
- Line-to-neutral voltage: $277$ V

| Harmonic | Current (A) | Percent of $I_L$ | Limit (percent of $I_L$) | Result | Harmonic Voltage $V_h = hX_sI_h$ (V) |
| --- | --- | --- | --- | --- | --- |
| 5th | 80 | 13.3% | 7.0% | Exceeds | 5.30 (1.9%) |
| 7th | 45 | 7.5% | 7.0% | Exceeds | 4.17 (1.5%) |
| 11th | 25 | 4.2% | 3.5% | Exceeds | 3.64 (1.3%) |
| 13th | 18 | 3.0% | 3.5% | Within | 3.10 (1.1%) |

- Total harmonic current: $\sqrt{80^2 + 45^2 + 25^2 + 18^2} = \sqrt{9374} \approx 96.8$ A
- $THD_I = 96.8/300 = 32.3\%$
- $TDD = 96.8/600 = 16.1\%$ (limit 8%)
- Voltage THD: $\sqrt{5.30^2 + 4.17^2 + 3.64^2 + 3.10^2}/277 = 8.26/277 \approx 3.0\%$ (limit 8% at 1 kV and below)
- K-factor of the drive current: $K = 479{,}606/99{,}374 \approx 4.8$

**Output**

The voltage distortion passes but the current distortion fails, so the installation is non-compliant even though the supply voltage looks acceptable. The allowed harmonic current is $0.08 \times 600 = 48$ A, which requires the drive group's $THD_I$ to be no more than $48/300 = 16\%$.

| Option | Expected Result |
| --- | --- |
| Keep six-pulse with reactors | Fails ($THD_I$ about 32%) |
| Twelve-pulse drives | [Inference] Typical residual $THD_I$ around 10% to 15%, which may pass TDD but the 11th and 13th harmonics need checking against the 3.5% individual limit |
| Eighteen-pulse drives or active front end | [Inference] Typical $THD_I$ well under 10%, likely to pass |
| Active harmonic filter (AHF) at the bus | To bring harmonic current down to about 30 A, the filter must supply about $\sqrt{96.8^2 - 30^2} \approx 92$ A of compensation, so a unit rated near 100 A is a reasonable starting point (confirm with the vendor) |

Harmonic currents from different sources do not add arithmetically, because their phase angles differ. The root-sum-square method used here is a common first-order approximation. A formal harmonic study or field measurement gives the final result.

#### Harmonic Mitigation Options

| Method | How It Works | Typical $THD_I$ Range [Inference] | Advantages | Limitations |
| --- | --- | --- | --- | --- |
| None (bare six-pulse, small source impedance) | Peaky capacitor-input current | About 80% to 120% | Lowest cost | Poor input current quality |
| DC link choke | Inductance in the DC bus smooths rectifier current | About 35% to 45% | Built into many drives, no AC-side voltage drop | Does not protect against line transients as well as a line reactor |
| 3% to 5% line (AC) reactor | Adds series impedance on the input | About 30% to 45% | Reduces harmonics, limits inrush, protects the rectifier from transients | Voltage drop of 3% to 5% at full load |
| Line reactor plus DC choke | Combined smoothing | About 25% to 35% | Better than either alone | Cost, space, voltage drop |
| Passive harmonic filter (broadband or tuned) | LC network absorbs harmonic current | About 5% to 15% at full load | Robust, no electronics | Performs best near full load, can resonate, leading power factor at light load |
| Twelve-pulse rectifier | Phase-shifting transformer cancels 5th and 7th | About 10% to 15% | No active electronics | Needs a transformer or special reactor, depends on balanced load |
| Eighteen-pulse rectifier | Cancels 5th, 7th, 11th, 13th | About 3% to 8% | Low distortion | Larger and costlier |
| Active harmonic filter (AHF) | Measures load current and injects cancelling current | About 3% to 10% (depends on rating) | Flexible, scalable, protects many loads | Capacity-limited, cost, needs correct CT placement |
| Active front end (AFE) | Controlled IGBT converter on the input | Under about 5% | Low harmonics, bidirectional power, controllable power factor | Higher cost, needs LCL filter, switching-frequency emissions |

Harmonic mitigation selection process:

```mermaid
flowchart TD
    A["Assess harmonic compliance at the PCC"] --> B{"Isc/IL ratio and TDD limit known?"}
    B -- "No" --> C["Obtain fault level and demand current, run a harmonic study"]
    C --> B
    B -- "Yes" --> D{"Estimated TDD within limit with standard drives?"}
    D -- "Yes" --> E["Install per manufacturer with built-in DC choke or line reactor"]
    D -- "Marginal" --> F["Add 3 to 5 percent line reactor, review capacitor banks"]
    D -- "No" --> G{"Is drive power concentrated in a few large drives?"}
    G -- "Yes" --> H["Use 12 or 18 pulse drives, or active front end"]
    G -- "No, many small drives" --> I["Use a central active harmonic filter or broadband passive filter"]
    E --> J["Re-check TDD, voltage THD, and resonance"]
    F --> J
    H --> J
    I --> J
    J --> K["Verify by measurement at the PCC under typical and worst-case load"]
```

#### Line Reactor Sizing

A line reactor's percent impedance is given on the drive's own rated current and voltage base. The inductance is:

$$L = \frac{\%Z}{100}\cdot\frac{V_{LL}}{\sqrt{3}\,\omega\,I_{rated}}, \qquad \omega = 2\pi f$$

**Example**

A 3% line reactor for a 480 V, 60 Hz drive with a rated input current of 40 A:

$$L = 0.03 \times \frac{480}{1.732 \times 377 \times 40} \approx 0.55\ \text{mH}$$

The fundamental voltage drop at full load is 3% of the line-to-neutral voltage, about $0.03 \times 277 \approx 8.3$ V per phase.

**Output**

The reactor's effect is large compared with the source. A 3% impedance on a drive rated about 33 kVA ($\sqrt{3}\times 480\times 40$) equals roughly 90% when converted to a 1000 kVA base, which is far larger than the 5.75% of the 1000 kVA transformer. The reactor therefore dominates the impedance seen by the rectifier. This is why a reactor reduces harmonic current from a drive on a stiff source.

### Output-Side Issues and Cable Length

#### PWM Edges and Cable Behavior

The inverter output is a train of fast voltage steps with amplitude equal to the DC bus voltage, which is approximately:

$$V_{DC} \approx \sqrt{2}\,V_{LL}$$

(about 680 V for a 480 V supply, and about 815 V for a 575 V supply). Modern IGBTs switch with rise times of tens to a few hundred nanoseconds [Inference], which gives voltage slew rates (dv/dt) of several kilovolts per microsecond.

At these speeds the motor cable no longer behaves as a lumped wire. It acts as a transmission line with surge (characteristic) impedance and propagation velocity:

$$Z_0 = \sqrt{\frac{L'}{C'}}, \qquad v = \frac{1}{\sqrt{L'C'}} = \frac{c}{\sqrt{\varepsilon_r}}$$

where $L'$ and $C'$ are inductance and capacitance per unit length, $c \approx 300$ m/µs, and $\varepsilon_r$ is the relative permittivity of the insulation. Typical motor cables have $Z_0$ of roughly 30 Ω to 100 Ω and $v$ of roughly 150 m/µs to 200 m/µs [Inference].

#### Reflected Wave Phenomenon

A voltage step launched by the drive travels to the motor, where it meets the motor's high-frequency surge impedance $Z_M$. When $Z_M \gg Z_0$, most of the wave reflects with a reflection coefficient:

$$\Gamma = \frac{Z_M - Z_0}{Z_M + Z_0}$$

and the voltage at the motor terminals approaches:

$$V_{pk} \approx (1 + \Gamma)\,V_{DC}$$

In the limit $\Gamma \to 1$ the peak approaches twice the DC bus voltage. Small motors typically have high surge impedance (hundreds of ohms), so they see the largest reflections [Inference].

**Critical cable length.** The reflected wave returns to the drive and re-reflects with the opposite sign because the inverter's source impedance is very low. If the round-trip time is shorter than the edge rise time $t_r$, the re-reflection arrives while the edge is still rising and cancels the overshoot. Overshoot therefore develops once the one-way delay exceeds about half the rise time:

$$l_{crit} \approx \frac{v\,t_r}{2}$$

**Example**

A 480 V drive has $V_{DC} \approx 680$ V and a rise time $t_r = 100$ ns. The cable has $Z_0 = 50\ \Omega$ and $v = 150$ m/µs. The motor has $Z_M = 500\ \Omega$.

- Reflection coefficient: $\Gamma = (500 - 50)/(500 + 50) = 0.818$
- Peak motor voltage: $V_{pk} \approx 1.818 \times 680 \approx 1236$ V
- Critical length: $l_{crit} = 0.5 \times 0.1\ \text{µs} \times 150\ \text{m/µs} = 7.5$ m
- With a dv/dt filter that lengthens the rise time to 3 µs, $l_{crit} = 0.5 \times 3 \times 150 = 225$ m

For a smaller motor surge impedance of $Z_M = 100\ \Omega$, $\Gamma = 0.333$ and $V_{pk} \approx 907$ V.

**Output**

For this fast-edge drive, overshoot is fully developed beyond roughly 7.5 m of cable and the motor sees about 1.8 times the DC bus voltage. A dv/dt filter extends the length at which overshoot is suppressed by a large factor, because the filter slows the edge. Real peaks can be higher than this single-pulse estimate because of DC bus ripple, ringing, and interaction between closely spaced pulses.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 410" width="700" height="410" role="img" aria-label="Motor Terminal Peak Voltage versus Cable Length (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Motor Terminal Peak Voltage versus Cable Length (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="1" stroke-opacity="0.5" stroke-dasharray="4 4">
<line x1="80" y1="280" x2="660" y2="280" />
<line x1="80" y1="190" x2="660" y2="190" />
<line x1="80" y1="100" x2="660" y2="100" />
<line x1="190" y1="320" x2="190" y2="108" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<line x1="80" y1="320" x2="660" y2="320" />
<line x1="80" y1="320" x2="80" y2="60" />
</g>
<g fill="none" stroke="currentColor">
<path d="M80,280 C105,270 135,140 190,108 C250,92 330,114 400,102 C470,94 560,110 650,104" stroke-width="2.5" />
<path d="M80,280 C200,277 350,258 650,232" stroke-width="2" stroke-dasharray="8 4" />
<path d="M80,280 L650,277" stroke-width="2" stroke-dasharray="2 4" />
</g>
<g fill="currentColor" stroke="none">
<text x="350" y="26" font-size="16" font-weight="bold" text-anchor="middle">Motor Terminal Peak Voltage versus Cable Length (svg_diagram)</text>
<text x="72" y="284" text-anchor="end" font-size="11">1.0</text>
<text x="72" y="194" text-anchor="end" font-size="11">1.5</text>
<text x="72" y="104" text-anchor="end" font-size="11">2.0</text>
<text x="80" y="338" text-anchor="middle" font-size="11">0</text>
<text x="190" y="338" text-anchor="middle" font-size="11">l_crit</text>
<text x="650" y="338" text-anchor="end" font-size="11">long cable</text>
<text x="300" y="86" font-size="11">No filter, fast IGBT edges</text>
<text x="420" y="224" font-size="11">Output reactor or dv/dt filter</text>
<text x="420" y="302" font-size="11">Sine wave filter (stays near 1.0)</text>
<text x="198" y="170" font-size="11">l_crit = v · t_r / 2</text>
<text x="370" y="362" text-anchor="middle">Motor cable length (not to scale)</text>
<text x="24" y="190" text-anchor="middle" transform="rotate(-90 24 190)">Peak motor voltage (multiple of DC bus voltage)</text>
<text x="370" y="392" text-anchor="middle" font-size="11">Conceptual shape only. Actual values depend on rise time, cable, motor surge impedance, and filters.</text>
</g>
</svg>

#### Motor Insulation Standards

Motors must withstand both the peak voltage and the rise time.

| Standard | Applies To | Limit |
| --- | --- | --- |
| NEMA MG 1 Part 30 | General-purpose motors, 600 V and below, on converters | Peak terminal voltage up to 1000 V with rise time 2 µs or longer |
| NEMA MG 1 Part 31 | Definite-purpose inverter-fed motors, 600 V and below | Peak terminal voltage up to 1600 V with rise time 0.1 µs or longer |
| IEC 60034-25 and IEC 60034-18-41 / -42 | Converter-fed cage induction motors | Voltage stress classes and partial-discharge qualification of insulation systems |

Practical consequences:

- A general-purpose motor on a 480 V drive with a long cable and fast edges can exceed the 1000 V general-purpose limit, as the example above shows.
- A 575 V to 600 V class system has a higher DC bus (about 815 V to 850 V), so the same reflection ratio produces peaks closer to the 1600 V limit.
- Inverter-duty or corona-resistant motors tolerate the stress better, but their stated limits still apply, so confirm cable length and rise-time limits with the motor manufacturer.
- Repeated stress at the first turns of the winding causes partial discharge and eventual turn-to-turn failure. The damage is cumulative, and failures can occur months or years after commissioning.

#### Other Cable Length Effects

**Charging current.** Every switching edge charges the cable's capacitance. As a transmission line, the cable draws a current pulse of about $V_{DC}/Z_0$ for the round-trip time, and the charge per edge is about $Q \approx C\,V_{DC}$, where $C$ is the cable's capacitance per phase. A first-order estimate of the average charging current is:

$$I_{c,avg} \approx 2 f_{sw}\,C\,V_{DC}$$

where $f_{sw}$ is the switching frequency. [Inference] This is an order-of-magnitude figure that excludes ringing and phase-to-phase interactions, so real RMS currents are higher.

**Example**

A 100 m shielded cable with 200 pF/m (typical, cable dependent) has $C = 20$ nF. For $V_{DC} = 680$ V and $f_{sw} = 4$ kHz:

$$I_{c,avg} \approx 2 \times 4000 \times 20\times10^{-9} \times 680 \approx 0.11\ \text{A}$$

The initial pulse amplitude for $Z_0 = 50\ \Omega$ is $680/50 \approx 13.6$ A for roughly 1.3 µs.

**Output**

The average current is small, but the peak pulses can reach tens of amperes on long cables. A small drive (rated a few amperes) can see these pulses as overcurrent or ground faults. This is why drive manuals give maximum cable lengths that shrink as the drive current rating falls.

**Voltage drop.** A long cable reduces the voltage reaching the motor:

$$\Delta V_{LL} \approx \sqrt{3}\,I\,L\,\left(R'\cos\varphi + X'\sin\varphi\right)$$

where $L$ is the cable length, $R'$ and $X'$ are the resistance and reactance per unit length, and $\varphi$ is the load power factor angle.

**Example**

A 40 A load at power factor 0.85 over 150 m of copper cable with $R' = 2.0$ mΩ/m (hot) and $X' = 0.1$ mΩ/m:

$$\Delta V_{LL} \approx 1.732 \times 40 \times 150 \times (0.002\times0.85 + 0.0001\times0.527) \approx 18.2\ \text{V}$$

**Output**

The drop is about 3.8% of 480 V. Because a drive's maximum output voltage cannot exceed its input voltage, the motor receives less than rated voltage at base speed. This reduces available torque and increases motor current. Larger conductors reduce the drop. A sine wave filter adds its own drop.

**Other long-cable effects:**

- **Leakage and ground-fault trips.** Capacitive current to the shield and ground increases with length.
- **Drive derating.** Some drives require a lower rated current or lower carrier frequency for long cables.
- **EMI.** Longer cables radiate and conduct more common-mode noise.
- **Motor heating.** Voltage harmonics and ringing add losses, and low terminal voltage raises current.
- **Parallel motors.** Multiple cables to several motors add capacitance and propagation paths. Use the total length for the drive's limit and consider a group filter.

#### Cable Length Guideline Bands

[Inference] The bands below are generic planning guidance. The drive manual, the motor manufacturer, and the filter manufacturer set the actual limits.

| Approximate Cable Length | Typical Concern | Typical Practice |
| --- | --- | --- |
| Under about 10 m (30 ft) | Overshoot limited by short propagation time, though very fast edges can still stress small motors | Standard shielded VFD cable, verify motor insulation rating |
| About 10 m to 50 m | Overshoot approaching its maximum with fast IGBT drives | Inverter-duty motor, or output reactor if the motor is not inverter rated |
| About 50 m to 150 m | Full overshoot, rising charging current, approaching drive length limit | Output reactor or dv/dt filter, consider reducing carrier frequency |
| About 150 m to 300 m | Charging-current trips, voltage drop, bearing currents | dv/dt filter or sine wave filter, larger conductors, drive long-cable settings |
| Above about 300 m, and submersible pumps | Severe voltage drop, charging current, long-term insulation stress | Sine wave filter at the drive, check motor insulation, consider relocating the drive or using a filter at the motor end |

#### Output Mitigation Devices

| Device | How It Works | Typical Benefit | Drawbacks | Typical Use |
| --- | --- | --- | --- | --- |
| Output (load) reactor | Series inductance slows edges and damps ringing | Moderate reduction of dv/dt and overshoot | Voltage drop of about 2% to 5%, can resonate with long cables, must be rated for the carrier frequency | Moderate cable lengths, older motors |
| dv/dt filter (RL or RLC) | Reactor plus damping network limits rise rate | Edges slowed to a few microseconds, overshoot limited, works on long cables | Losses, size, carrier frequency limits | Cable lengths up to a few hundred meters |
| Sine wave filter (LC) | Low-pass filter removes switching ripple and delivers a near-sinusoidal voltage | Eliminates reflected waves and most dv/dt, strongly reduces motor noise | Voltage drop of about 5% to 10% of fundamental, losses, derating, fixed carrier frequency, limit on output frequency | Very long cables, submersible motors, old or non-inverter-rated motors |
| Motor-end terminator (RC network at the motor) | Matches the motor's surge impedance to the cable | Suppresses reflections | Losses, extra hardware at the motor | Long cables where a drive-side filter is impractical |
| Common-mode choke | High impedance to common-mode current | Reduces bearing and ground currents | Does nothing for differential overshoot | Bearing current mitigation, EMC |
| Lower carrier frequency | Fewer edges per second | Less charging current and fewer stress events | More audible noise and torque ripple | First-line adjustment |

**Sine wave filter sizing.** The filter is an LC low-pass with cutoff frequency:

$$f_c = \frac{1}{2\pi\sqrt{LC}}$$

The cutoff must be well above the maximum output (fundamental) frequency and well below the switching frequency, so that the filter passes the fundamental and rejects the carrier. Defining the filter in per-unit terms, with base impedance $Z_b = V_{LL}/(\sqrt{3}\,I_{rated})$, the inductive reactance $x_L = \omega L/Z_b$ and the capacitive susceptance $b_C = \omega C Z_b$ give:

$$f_c = \frac{f_1}{\sqrt{x_L\,b_C}}$$

**Example**

A 480 V, 60 Hz, 40 A drive with a switching frequency of 4 kHz. Choose $x_L = 0.08$ and $b_C = 0.05$.

- $Z_b = 480/(1.732 \times 40) = 6.93\ \Omega$
- $L = 0.08 \times 6.93/377 \approx 1.47$ mH
- $C = 0.05/(377 \times 6.93) \approx 19.1$ µF per phase (equivalent)
- $f_c = 60/\sqrt{0.08 \times 0.05} \approx 949$ Hz

**Output**

The cutoff of about 950 Hz is about 16 times the 60 Hz fundamental and about a quarter of the 4 kHz carrier, so it passes the fundamental and attenuates the carrier. The reactive voltage drop at full load is roughly $x_L \approx 8\%$. Real filters also include damping and must be matched to the drive's carrier frequency, so use manufacturer-selected products.

Output-side mitigation selection process:

```mermaid
flowchart TD
    A["Gather cable length, motor insulation data, drive data"] --> B{"Total cable length within the drive maximum?"}
    B -- "No" --> C["Use an output filter rated for the length, or relocate the drive"]
    B -- "Yes" --> D{"Motor inverter rated and length below the reflected-wave limit?"}
    D -- "Yes" --> E["Shielded symmetrical VFD cable with 360 degree bonding, no filter needed"]
    D -- "No" --> F{"Which case applies?"}
    F -- "Short to moderate length" --> G["Output reactor or dv/dt filter"]
    F -- "Long cable, submersible, or old motor" --> H["Sine wave filter"]
    F -- "Several motors in parallel" --> I["Group filter at the drive, sum cable lengths, separate overloads"]
    G --> J["Check bearing current mitigation and charging current"]
    H --> J
    I --> J
    E --> J
    J --> K["Measure motor terminal voltage and verify against motor limits"]
```

### PLC Integration and Monitoring

#### Noise Immunity at the PLC

A drive is the largest noise source in most panels. PLC wiring needs these protections:

- **Placement.** Mount the PLC, I/O modules, and network switches away from drives, reactors, and filters (different zone or enclosure).
- **Cable segregation.** Keep signal and network cables at least 200 mm to 300 mm from motor cables, and cross at 90°.
- **Analog signals.** Use shielded twisted pair, terminate the shield at one end (typically the receiving end) unless the manufacturer directs otherwise, and prefer 4-20 mA over 0-10 V for noise immunity and wire-break detection. Add signal isolators where ground potential differences exist.
- **Digital signals.** Use interposing relays or opto-isolation for long runs next to power cables, and add input filter time in the PLC for noisy inputs where the process allows.
- **Networks.** Use shielded industrial Ethernet cable, ground the shields per the network guidelines, and consider fiber optic links in severe environments.
- **24 VDC supply.** Power the PLC and sensors from a separate supply with filtering, and do not share it with contactor coils or drive control circuits that generate transients.
- **Suppression.** Add RC or diode suppression across relay and contactor coils near the PLC.

#### Drive Diagnostics Available to the PLC

| Data | Use |
| --- | --- |
| Output current, torque, power | Load monitoring, derating margin |
| Heatsink or module temperature | Early warning of cooling problems |
| Drive thermal model (percent of limit) | Overload prediction |
| DC bus voltage | Supply sag, overvoltage, or fault diagnosis |
| Ground fault and short-circuit faults | Cable and motor insulation problems |
| Input phase loss and supply status | Supply problems |
| Fan run time, operating hours, energy counters | Maintenance planning |
| Fault and warning codes and history | Root-cause analysis |
| Power meter data (THD, TDD, power factor) from a separate meter | Harmonic monitoring at the bus |

#### Structured Text Example: Installation Condition Supervision

**Example**

The following illustrative function block calculates the available drive current after temperature, altitude, and switching-frequency derating, checks total motor cable length against drive limits (with or without an output filter), and supervises heatsink temperature, DC bus level, and ground faults. It is application-level supervision and is not a safety function. The derating rates, length limits, and thresholds are example parameters that must come from the drive documentation.

```iecst
FUNCTION_BLOCK FB_DriveInstallCheck
VAR_INPUT
    I_Rated_A          : REAL;           (* rated output current at reference conditions *)
    I_Load_A           : REAL;           (* measured motor current *)
    T_Amb_C            : REAL;           (* air temperature at the drive intake *)
    T_Ref_C            : REAL := 40.0;   (* reference temperature, vendor specific *)
    DerateTemp_PerC    : REAL := 0.02;   (* fraction of rated current lost per degC above reference *)
    Altitude_m         : REAL;
    Alt_Ref_m          : REAL := 1000.0;
    DerateAlt_Per100m  : REAL := 0.01;   (* fraction lost per 100 m above reference *)
    DerateSw_Factor    : REAL := 1.0;    (* factor for the chosen carrier frequency *)
    CableLen1_m        : REAL;           (* motor cable length, motor 1 (0 if unused) *)
    CableLen2_m        : REAL;
    CableLen3_m        : REAL;
    CableLen4_m        : REAL;
    MaxLen_Plain_m     : REAL;           (* drive maximum total cable length, no output filter *)
    MaxLen_Filtered_m  : REAL;           (* drive maximum total cable length with the installed filter type *)
    FilterInstalled    : BOOL;
    Heatsink_C         : REAL;
    HeatsinkWarn_C     : REAL := 80.0;
    HeatsinkTrip_C     : REAL := 90.0;
    GroundFault        : BOOL;           (* drive ground-fault status *)
    DcBus_V            : REAL;
    DcBusNom_V         : REAL;
END_VAR
VAR_OUTPUT
    DerateFactor       : REAL;
    I_Avail_A          : REAL;
    LoadPct            : REAL;           (* load as percent of the derated available current *)
    TotalLen_m         : REAL;
    LenStatus          : INT;            (* 0 OK, 1 output filter required, 2 exceeds limit even with filter *)
    Alarm              : INT;            (* 0 none, 501 ground fault, 502 heatsink trip level, 503 overload vs derated current,
                                            504 cable too long, 505 output filter required, 506 heatsink warning, 507 DC bus abnormal *)
END_VAR
VAR
    kT                 : REAL;
    kA                 : REAL;
    HsWarn             : BOOL;
    DcBusAbnormal      : BOOL;
END_VAR

(* Derating *)
kT := 1.0 - DerateTemp_PerC * MAX(0.0, T_Amb_C - T_Ref_C);
kA := 1.0 - DerateAlt_Per100m * MAX(0.0, (Altitude_m - Alt_Ref_m) / 100.0);
DerateFactor := LIMIT(0.0, kT * kA * DerateSw_Factor, 1.0);
I_Avail_A := I_Rated_A * DerateFactor;

IF I_Avail_A > 0.0 THEN
    LoadPct := I_Load_A / I_Avail_A * 100.0;
ELSE
    LoadPct := 999.0;
END_IF;

(* Total motor cable length: parallel motor cables add *)
TotalLen_m := CableLen1_m + CableLen2_m + CableLen3_m + CableLen4_m;

IF TotalLen_m <= MaxLen_Plain_m THEN
    LenStatus := 0;
ELSIF TotalLen_m <= MaxLen_Filtered_m THEN
    IF FilterInstalled THEN
        LenStatus := 0;
    ELSE
        LenStatus := 1;
    END_IF;
ELSE
    LenStatus := 2;
END_IF;

(* Heatsink warning with 5 K hysteresis *)
IF Heatsink_C >= HeatsinkWarn_C THEN
    HsWarn := TRUE;
ELSIF Heatsink_C < (HeatsinkWarn_C - 5.0) THEN
    HsWarn := FALSE;
END_IF;

(* DC bus supervision, example thresholds *)
IF DcBusNom_V > 0.0 THEN
    DcBusAbnormal := (DcBus_V > 1.12 * DcBusNom_V) OR (DcBus_V < 0.85 * DcBusNom_V);
ELSE
    DcBusAbnormal := FALSE;
END_IF;

(* Alarm priority *)
IF GroundFault THEN
    Alarm := 501;
ELSIF Heatsink_C >= HeatsinkTrip_C THEN
    Alarm := 502;
ELSIF LenStatus = 2 THEN
    Alarm := 504;
ELSIF LoadPct > 100.0 THEN
    Alarm := 503;
ELSIF LenStatus = 1 THEN
    Alarm := 505;
ELSIF HsWarn THEN
    Alarm := 506;
ELSIF DcBusAbnormal THEN
    Alarm := 507;
ELSE
    Alarm := 0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

Using a 60 A drive, 2% per °C and 1% per 100 m derating rates, a switching factor of 1.0, and a drive maximum of 50 m (plain) or 300 m (with filter):

| Scenario | Derate Factor | Available Current | Load | Cable Status | Result |
| --- | --- | --- | --- | --- | --- |
| 35 °C, 200 m altitude, 40 A, one motor at 20 m | 1.00 | 60.0 A | 66.7% | OK | Alarm 0 |
| 50 °C, 1500 m altitude, 40 A, one motor at 20 m | $0.80\times0.95 = 0.76$ | 45.6 A | 87.7% | OK | Alarm 0 |
| 50 °C, 1500 m altitude, 48 A, one motor at 20 m | 0.76 | 45.6 A | 105.3% | OK | Alarm 503 (overload versus derated current) |
| 35 °C, sea level, 40 A, two motors with 60 m and 45 m cables, no filter | 1.00 | 60.0 A | 66.7% | Total 105 m, filter required | Alarm 505 |
| Same cables with a filter installed | 1.00 | 60.0 A | 66.7% | Total 105 m, within the filtered limit | Alarm 0 |

#### Structured Text Example: Harmonic Monitoring

**Example**

The following illustrative function block uses readings from a power meter at the bus (for example, over a fieldbus) to compute total demand distortion and true power factor, and it raises time-delayed warnings. The TDD limit must be set from the harmonic study (the default of 8% corresponds to the "20 to below 50" row of the example limits table).

```iecst
FUNCTION_BLOCK FB_HarmonicMonitor
VAR_INPUT
    THD_I_Pct        : REAL;            (* current THD from the meter, percent of fundamental *)
    I_Fund_A         : REAL;            (* fundamental current at the measurement point *)
    I_Demand_A       : REAL;            (* maximum demand load current I_L at the PCC *)
    TDD_Limit_Pct    : REAL := 8.0;     (* set from the study and the applicable limits *)
    THD_V_Pct        : REAL;            (* voltage THD from the meter *)
    THD_V_Limit_Pct  : REAL := 8.0;
    DPF              : REAL;            (* displacement power factor *)
    AlarmDelay       : TIME := T#10m;   (* sustained condition required before warning *)
END_VAR
VAR_OUTPUT
    TDD_Pct          : REAL;
    PF_True          : REAL;
    Warn_TDD         : BOOL;
    Warn_THDV        : BOOL;
END_VAR
VAR
    tTdd             : TON;
    tThdv            : TON;
    Hd               : REAL;
END_VAR

Hd := THD_I_Pct / 100.0;

IF I_Demand_A > 0.0 THEN
    TDD_Pct := Hd * I_Fund_A / I_Demand_A * 100.0;
ELSE
    TDD_Pct := 0.0;
END_IF;

PF_True := DPF / SQRT(1.0 + Hd * Hd);

tTdd(IN := (TDD_Pct > TDD_Limit_Pct), PT := AlarmDelay);
tThdv(IN := (THD_V_Pct > THD_V_Limit_Pct), PT := AlarmDelay);

Warn_TDD  := tTdd.Q;
Warn_THDV := tThdv.Q;
END_FUNCTION_BLOCK
```

**Output**

With $THD_I = 32.3\%$, $I_{fund} = 300$ A, $I_L = 600$ A, $THD_V = 3.0\%$, and $DPF = 0.97$:

| Quantity | Result |
| --- | --- |
| TDD | 16.1% (above the 8% limit, so Warn_TDD asserts after 10 minutes sustained) |
| True power factor | $0.97/\sqrt{1 + 0.323^2} \approx 0.923$ |
| Voltage THD warning | Not asserted (3.0% is below 8%) |

**Key Points**

- A meter's THD output is relative to the instantaneous fundamental, so use TDD (relative to $I_L$) for compliance trending.
- Data-type and function details (such as `SQRT` and `TON` usage) differ among PLC platforms. Adapt the blocks to the target environment.
- Trending these values against production and capacitor bank switching often shows the cause of intermittent distortion.

### Commissioning and Measurement

#### Commissioning Checklist

- Verify the drive rating, input and output conductor sizes, protective device types, and SCCR against the drawings and the drive manual.
- Confirm the supply voltage, phase balance, and phase sequence.
- Check enclosure ventilation, filter condition, fan operation, clearances, and the maximum temperature under load.
- Verify the EMC filter configuration (enabled or disabled per the grounding system), PE connections, and 360° shield terminations at both ends.
- Measure the insulation resistance of the motor and the cable with the drive disconnected. Never apply an insulation tester through the drive. Use the test voltage the manufacturer specifies (commonly 500 V or 1000 V DC for low-voltage motors).
- Confirm the motor insulation rating and the drive's maximum cable length with the filter type installed.
- Set the carrier frequency, motor data, and thermal protection, and enable any long-cable or filter-related parameters.
- Verify that RCD type and settings are compatible with expected leakage current.
- Test the output contactor and bypass interlocks, if present.
- Measure the line harmonics and the motor terminal voltage (below), and record the results.
- Verify the PLC analog and network signals with the drive running at high load, and check for noise.
- Document settings, measured values, and any filters installed.

#### Measurement Practice

| Measurement | Instrument | Notes |
| --- | --- | --- |
| Line current and voltage harmonics | Power quality analyzer, Class A per IEC 61000-4-30, harmonic measurement per IEC 61000-4-7 | Measure at the PCC at several load levels, record over a representative period |
| Motor terminal voltage peak and rise time | Oscilloscope with differential high-voltage probe (adequate bandwidth, commonly 100 MHz or more) rated for the bus voltage | Measure at the motor terminals, not at the drive, and use safe probing methods |
| Common-mode and shaft voltage | Oscilloscope with suitable probes | Specialist measurement, follow the motor manufacturer's guidance |
| Leakage current | Clamp-on leakage meter with appropriate bandwidth | Standard meters may not read high-frequency leakage accurately |
| Temperatures | Infrared camera, thermal sensors | Inspect connections, reactors, and heatsinks under load |

**Key Points**

- A standard multimeter cannot measure PWM output voltage reliably, so do not use it to judge motor terminal voltage.
- Compare measured peak voltage and rise time with the motor's rated limits (see the motor insulation standards above).
- Repeat harmonic measurements after any mitigation or after plant changes.

### Troubleshooting

| Symptom | Likely Causes | Corrective Actions |
| --- | --- | --- |
| Drive trips on overcurrent or ground fault at start with a long motor cable | Charging current pulses, cable capacitance, high carrier frequency | Reduce carrier frequency, add an output reactor or sine filter, shorten the cable, check the drive's cable length limit and settings |
| Motor winding failure near the line end, weeks or months after installation | Reflected-wave overshoot, motor insulation not inverter rated | Use an inverter-duty motor, add a dv/dt or sine filter, shorten the cable, measure peak voltage and rise time |
| Bearing fluting or noise, bearing failures | EDM or circulating common-mode currents | Verify shield bonding, add a shaft grounding ring and an insulated bearing, add a common-mode choke, check motor frame grounding |
| RCD trips when the drive powers up | Leakage current through the EMC filter and cable capacitance | Use a Type B RCD, reduce carrier frequency, shorten the cable, disable the internal filter if the grounding system and the manual allow |
| Transformer or generator runs hot, voltage waveform distorted | High harmonic current, weak source | Run a harmonic study, add line reactors, use a K-rated transformer, add an active filter, derate the generator |
| Capacitor bank fuses blow or capacitors fail | Resonance with drive harmonics | Check the resonant order, convert to a detuned bank, or replace with an active filter |
| PLC analog reference noisy, network errors near the drive | EMC coupling, poor shield termination, shared raceways | Separate cables, terminate shields correctly, use 4-20 mA, add ferrites or isolators, improve bonding |
| Drive overtemperature trip in warm months | Insufficient enclosure cooling, clogged filters, derating ignored | Clean or replace filters, add or resize cooling, check derating at the actual ambient |
| DC bus undervoltage trips on weak supply or during large load starts | Supply sag, high source impedance, unbalance | Check supply voltage, add line reactor, review ride-through settings, correct unbalance |
| Motor runs hot or lacks torque at the end of a long cable | Cable voltage drop, filter voltage drop | Increase conductor size, compensate with drive voltage boost if available, review the filter selection |
| Radio or instrument interference | Internal filter disabled or poor shielding | Enable the filter where allowed, fix 360° shield bonding, check motor-side shielding |
| Unbalanced input currents | Supply voltage unbalance, loose connection | Check phase voltages and connections, add a line reactor |
| Intermittent faults after maintenance or modification | Broken shield bond, loose PE, cable swapped to unshielded type | Inspect and re-torque terminations, restore the shield continuity |

### Safety and Standards Considerations

- **Stored energy.** DC bus capacitors remain charged after the supply is removed. Wait for the manufacturer's discharge time, verify zero voltage at the DC terminals, and apply lockout/tagout.
- **High leakage current.** Follow the PE requirements for drives with high touch current, and do not rely on plug-and-socket connections for such drives.
- **Hot surfaces.** Reactors, filters, and heatsinks can be hot enough to burn or ignite nearby materials. Provide clearance and guards.
- **Arc flash.** Drive input sections are energized equipment, and work practices must follow the applicable arc-flash and electrical safety standards.
- **Relevant standards** (verify current editions and local applicability): IEC 61800-3 (EMC), IEC 61800-5-1 and UL 61800-5-1 (safety), IEC 60034-25 (converter-fed motors), NEMA MG 1 Parts 30 and 31 (inverter-fed motor voltage limits), IEEE 519, IEC 61000-3-2, and IEC 61000-3-12 (harmonics), IEC 61000-4-7 and IEC 61000-4-30 (measurement), and NFPA 70 (NEC) Articles 250 and 430.

**Conclusion**

Drive installation quality is determined by three connected problems. Thermal and environmental design keeps the drive within its rating. Input-side harmonic management protects the supply and meets limits at the PCC, which requires calculating TDD, checking resonance with capacitor banks, and choosing reactors, multi-pulse, active filters, or an active front end based on the source stiffness and the load. Output-side design controls reflected waves, charging current, voltage drop, and bearing currents, which requires attention to the motor insulation rating, cable type and length, filter selection, and 360° shield bonding. Good grounding and segregation tie these together and protect PLC signals from drive noise. The PLC can then supervise derating margin, temperatures, DC bus level, ground faults, and power quality, which helps reveal installation problems early.

**Related Topics**

- Active front end design, LCL filters, and regenerative operation
- Harmonic studies, power quality surveys, and IEEE 519 compliance reporting
- Motor insulation systems, partial discharge, and inverter-duty motor specifications
- Bearing current mitigation: shaft grounding rings, insulated bearings, and common-mode chokes
- Sine wave filter and dv/dt filter selection and application
- EMC design for enclosures, shielding, and cable glands
- Long-cable and submersible pump drive applications
- Drive enclosure thermal design, heat load calculation, and cooling selection
- Drive grounding in IT, TN, and TT systems and RCD selection
- Condition monitoring of drives, capacitors, and cooling systems through PLC data