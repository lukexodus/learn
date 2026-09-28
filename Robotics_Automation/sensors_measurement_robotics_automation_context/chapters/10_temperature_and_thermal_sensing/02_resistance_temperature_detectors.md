## Resistance Temperature Detectors

### Physical Principle

A resistance temperature detector (RTD) exploits the predictable, well-characterized increase in electrical resistance of a pure metal conductor as its temperature rises, providing a highly stable and repeatable resistance-versus-temperature relationship.

$$R_T = R_0 (1 + \alpha_1 T + \alpha_2 T^2 + \ldots)$$

Where $R_T$ is the resistance at temperature $T$, $R_0$ is the resistance at a defined reference temperature (conventionally 0°C), and $\alpha_1, \alpha_2, \ldots$ are material-specific temperature coefficients, with higher-order terms becoming necessary for accurate representation over wide temperature spans (the relationship is closely linear over moderate ranges but exhibits measurable curvature over the full rated span).

**Key Points**

- Platinum is the dominant RTD element material due to its excellent chemical inertness, highly repeatable and stable resistance-temperature relationship, and wide usable temperature range, with Pt100 (100 Ω at 0°C) and Pt1000 (1000 Ω at 0°C) being the most common standardized platinum RTD types.
- Nickel and copper RTD elements are also used in specific applications, offering different cost, sensitivity, and temperature-range tradeoffs compared to platinum, though platinum types dominate general industrial and precision temperature measurement.
- Because RTDs rely on a fundamental, physically stable material property (metallic resistivity) rather than a junction effect, they generally offer superior long-term stability and accuracy compared to thermocouples, at the cost of a narrower usable temperature range and the need for an externally applied excitation current (RTDs are passive resistive elements, not voltage-generating like thermocouples).

### Construction Types

**Wire-Wound RTDs**

A fine platinum wire is wound around a ceramic or glass mandrel (or, in high-precision variants, suspended in a strain-free configuration to avoid resistance changes from mechanical stress on the wire).

**Key Points**

- Strain-free wire-wound construction (where the platinum wire is not bonded under tension to its supporting mandrel) achieves the highest accuracy and long-term stability among RTD construction types, since mechanical strain on the platinum element itself introduces a piezoresistive-like error superimposed on the intended purely thermal resistance change—an unwanted effect distinct from the thermal resistance response that is the RTD's actual measurement principle.
- Generally more expensive and more mechanically fragile (particularly to shock and vibration) than thin-film construction, making wire-wound RTDs the preferred choice primarily in laboratory and high-precision reference-standard applications rather than general industrial deployment.

**Thin-Film RTDs**

A thin layer of platinum is deposited onto a flat ceramic substrate via sputtering or similar thin-film deposition techniques, then laser-trimmed to achieve precise resistance tolerance.

**Key Points**

- Significantly lower cost and smaller physical size than wire-wound construction, along with improved mechanical robustness (better shock/vibration tolerance) due to the platinum film's intimate bonding to a rigid substrate, making thin-film RTDs the dominant construction type in general industrial and robotics temperature sensing applications.
- Slightly lower long-term stability and somewhat greater self-heating sensitivity compared to premium strain-free wire-wound designs, representing an accepted accuracy-versus-cost/robustness tradeoff for the vast majority of industrial applications not requiring laboratory-reference-grade precision.

### Signal Conditioning: Lead Wire Compensation

Because RTDs are passive resistive elements measured by passing a known excitation current through them and measuring the resulting voltage drop, the resistance of the lead wires connecting the RTD to the measurement instrument adds directly to the measured resistance unless compensated—a significant practical concern given the comparatively low nominal resistance of standard RTD types (particularly Pt100).

`(svg_diagram)` — RTD 2-wire, 3-wire, and 4-wire configurations:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260">
<title>RTD Lead Wire Configurations (svg_diagram)</title>
<text x="10" y="20" font-size="11" fill="#333">2-Wire (lead resistance uncompensated)</text>
<circle cx="60" cy="50" r="15" fill="#c9a876" />
<line x1="75" y1="50" x2="200" y2="50" stroke="#333" stroke-width="2" />
<rect x="200" y="35" width="60" height="30" fill="none" stroke="#333" />
<text x="210" y="55" font-size="9" fill="#333">Meter</text>

<text x="10" y="105" font-size="11" fill="#333">3-Wire (compensates lead resistance in bridge)</text>

<circle cx="60" cy="140" r="15" fill="`#c9a876`" />

<line x1="75" y1="135" x2="200" y2="120" stroke="#333" stroke-width="2" />

<line x1="75" y1="145" x2="200" y2="150" stroke="#333" stroke-width="2" />

<line x1="60" y1="155" x2="200" y2="135" stroke="#333" stroke-width="2" stroke-dasharray="3,2" />

<rect x="200" y="105" width="60" height="55" fill="none" stroke="#333" />

<text x="210" y="135" font-size="9" fill="#333">Meter</text>

<text x="10" y="200" font-size="11" fill="#333">4-Wire (full Kelvin, most accurate)</text>

<circle cx="60" cy="230" r="15" fill="`#c9a876`" />

<line x1="75" y1="222" x2="200" y2="210" stroke="#333" stroke-width="2" />

<line x1="75" y1="238" x2="200" y2="250" stroke="#333" stroke-width="2" />

<line x1="75" y1="228" x2="200" y2="225" stroke="#333" stroke-width="1.5" stroke-dasharray="3,2" />

<line x1="75" y1="232" x2="200" y2="235" stroke="#333" stroke-width="1.5" stroke-dasharray="3,2" />

<rect x="200" y="200" width="60" height="60" fill="none" stroke="#333" />

<text x="210" y="235" font-size="9" fill="#333">Meter</text>

</svg>

**Key Points**

- 2-wire configurations provide no lead resistance compensation, with both lead wires' resistance directly added to the measured RTD resistance; this configuration is acceptable only where lead length is very short or where the resulting error is negligible relative to the required measurement accuracy.
- 3-wire configurations (the most common industrial standard) route a third wire to enable a bridge-based measurement scheme that cancels lead resistance under the assumption that all three lead wires have matched resistance (equal length and gauge), substantially reducing but not perfectly eliminating lead-wire error compared to a 2-wire connection.
- 4-wire (Kelvin) configurations use separate current-carrying and voltage-sensing lead pairs, so that lead wire resistance does not appear in the voltage measurement at all (since negligible current flows through the voltage-sensing leads), providing the highest achievable accuracy and complete immunity to lead wire resistance and length, at the cost of an additional wire compared to the 3-wire scheme.

### Self-Heating Error

**Key Points**

- Because RTD measurement requires passing an excitation current through the resistive element, the resulting $I^2R$ power dissipation causes a small, generally undesirable temperature rise in the sensing element itself above the true ambient/process temperature being measured—an error source unique to RTDs (and other actively excited resistive sensors) that thermocouples, as passive voltage-generating devices, do not exhibit.
- Self-heating error is minimized by using the lowest practical excitation current consistent with adequate signal-to-noise ratio, and is generally more significant in applications with poor thermal coupling between the RTD element and the medium being measured (e.g., still air versus a well-stirred liquid bath), since good thermal coupling more effectively carries away the self-heating-generated excess heat.

### Comparison to Thermocouples

**Key Points**

- RTDs generally offer superior accuracy, repeatability, and long-term stability compared to thermocouples, but over a narrower usable temperature range (typically limited to a few hundred degrees Celsius for standard platinum RTDs, versus the much higher temperature capability of high-temperature thermocouple types).
- RTDs require an externally applied excitation current and more involved lead-wire compensation considerations (2/3/4-wire configurations) compared to a thermocouple's simple passive voltage output, though a thermocouple's requirement for cold-junction compensation represents a comparable, if different in kind, signal-conditioning complexity.
- [Inference] RTDs are generally preferred over thermocouples in applications prioritizing measurement accuracy and stability within a moderate temperature range, while thermocouples remain preferred for very high-temperature applications or where the thermocouple's faster response time (from typically lower thermal mass) and greater mechanical/vibration robustness are specifically advantageous.

### Application Context in Robotics & Automation

**Example**

A robotic arm's servo motor housings are each fitted with a thin-film Pt100 RTD in a 3-wire configuration to monitor winding temperature, feeding into the motor drive's thermal protection logic that reduces commanded torque or triggers a fault if temperature approaches a rated thermal limit—the 3-wire configuration providing adequate lead-resistance compensation given the moderate cable runs typical within a robotic arm's internal wiring harness, while the RTD's superior long-term stability compared to a thermocouple alternative ensures the thermal protection threshold remains accurate over years of continuous operation without recalibration.

**Key Points**

- Standard applications: motor and actuator winding temperature monitoring, precision process temperature control in manufacturing and laboratory automation, ambient/environmental temperature monitoring in automated systems, and any application prioritizing long-term calibration stability over the wider temperature range or faster response time offered by thermocouples.
- Industrial PLC and DCS analog input modules commonly provide dedicated RTD input channels supporting 2-, 3-, and 4-wire configurations with integrated linearization (applying the standardized platinum resistance-temperature reference curve) to output directly usable temperature values.

**Related Topics**

- Thermocouple Principles and Cold-Junction Compensation
- Thermistors and NTC/PTC Temperature Sensing
- Infrared and Non-Contact Temperature Sensing
- PLC Analog Input Modules and Signal Conditioning
- Motor and Actuator Thermal Protection
- Wheatstone Bridge Signal Conditioning and Instrumentation Amplifiers