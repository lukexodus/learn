## Thermal Expansion and Temperature Effects


Temperature changes the size, stiffness, strength, friction, and actuation behavior of every component in an end-effector. Thermal expansion is the dimensional response of a material to a temperature change, quantified by the coefficient of thermal expansion (CTE). Temperature effects in a wider sense also include thermal stress from restrained growth, differential expansion between dissimilar materials, thermal gradients that bend structures, temperature-dependent material properties, and the thermal behavior of actuators and sensors. For tooling, these effects are rarely large in absolute terms, but they accumulate along long lever arms, occur between mating parts of different materials, and change slowly enough that they are often misdiagnosed as robot inaccuracy.

**Key Points**

- Linear growth is $\Delta L = \alpha L \Delta T$. Small coefficients multiplied by long lengths and wide temperature ranges still give hundredths to tenths of a millimetre.
- A free body grows without stress. A restrained body develops thermal stress of roughly $E\alpha\Delta T$, which is large for stiff materials.
- Differential expansion between materials changes fits, preloads, and bond-line stresses, even when the whole tool is at one uniform temperature.
- Temperature gradients bend structures. A uniform temperature change mainly changes size, but a gradient changes shape.
- Material properties (modulus, strength, hardness, friction, magnet strength, motor constants) are temperature-dependent and set the usable operating window.
- All numeric material values in this reference are approximate, room-temperature, grade-dependent figures. Always confirm against supplier datasheets for the actual alloy, grade, and temperature range.

---

### 1. Why Temperature Matters for End-Effectors

| Source or Environment | Typical Effect | Affected Tooling Feature |
| --- | --- | --- |
| Servo gripper motor and gearbox self-heating | Housing growth, winding resistance rise, torque derating | Electric gripper jaw position and force |
| Process heat (welding, laser processing, soldering, hot-melt dispensing) | Radiant and conductive heating of tool body | Torches, nozzles, sensors, cable harnesses |
| Hot workpieces (forgings, castings, heat-treated or molded parts) | Heavy radiant and contact heat load, workpiece shrinkage while held | Jaws, pads, cooling circuits |
| Cold environments (freezers, cold chain, outdoor winter, cryogenic) | Contraction, elastomer hardening, lubricant stiffening, brittleness | Seals, vacuum cups, bearings |
| Ambient swings (shift change, HVAC cycling, sunlight) | Slow dimensional drift of long tools and frames | Long booms, large vacuum frames |
| Compressed-air expansion at exhaust | Local cooling, condensation, possible icing | Valves, silencers, vacuum generators |
| Washdown, steam, sterilization | Thermal cycling and shock | Food and pharma tooling |

**Key Points**

- Stable, repeatable offsets (a constant tool-length error) can often be removed by TCP calibration.
- Drift that changes with duty cycle, ambient temperature, or time since start-up cannot be calibrated out once and must be bounded by design, compensated actively, or validated across the operating range.

---

### 2. Thermal Expansion Fundamentals

#### 2.1 Linear, Area, and Volumetric Expansion

The (instantaneous) linear CTE is defined as:

$$\alpha = \frac{1}{L_0}\frac{dL}{dT}$$

For a small temperature change with a constant mean coefficient:

$$\Delta L = \alpha L_0 \Delta T, \qquad L = L_0\left(1 + \alpha\Delta T\right)$$

When $\alpha$ varies significantly over the range (cryogenic work, high-temperature work, polymers near a glass transition):

$$\Delta L = L_0\int_{T_0}^{T}\alpha(T')\,dT', \qquad \bar{\alpha} = \frac{1}{T - T_0}\int_{T_0}^{T}\alpha(T')\,dT'$$

For isotropic materials:

$$\text{area growth} \approx 2\alpha\Delta T, \qquad \text{volume growth: } \beta \approx 3\alpha$$

For anisotropic materials (composites, wood, some single crystals, printed polymers), $\beta \approx \alpha_1 + \alpha_2 + \alpha_3$ and each direction must be treated separately.

**Reference temperature:** Dimensions on drawings and measurement results are defined at 20 °C (ISO 1). A part inspected in a warm shop must be corrected or soaked to 20 °C. Therefore $\Delta T$ in tooling calculations is normally measured from 20 °C.

**Unit reminder:** $\alpha$ is commonly written in $10^{-6}$/K (equivalently µm/m·K or ppm/K). A material with $\alpha = 12 \times 10^{-6}$/K grows 12 µm per metre per kelvin, or 0.012 mm per metre per K.

#### 2.2 Representative Material Properties

Approximate values near room temperature. Real values depend on grade, heat treatment, fill, layup, and temperature.

| Material | CTE $\alpha$ (10⁻⁶/K) | Thermal Conductivity (W/m·K) | Notes for Tooling |
| --- | --- | --- | --- |
| Aluminum 6061 | 23.6 | ~167 | Light, high growth, good heat spreader |
| Carbon steel | ~11.7 | ~45–50 | Baseline structural/tooling steel |
| Stainless 304 | ~17.3 | ~16 | Higher growth and poor conductivity |
| Stainless 17-4 PH / 416 | ~10–11 | ~16–25 | Closer to carbon steel |
| Cast iron | ~10–11 | ~45–55 | Good damping, moderate growth |
| Titanium Ti-6Al-4V | ~8.6 | ~6.7 | Low growth, poor conductivity |
| Brass | ~19–20 | ~110–120 | Wear surfaces, bushings |
| Copper | ~17 | ~390 | Heat sinks, cooled jaws |
| Magnesium (AZ31) | ~26 | ~96 | Very light, high growth |
| Tungsten carbide | ~4.5–6 | ~80–110 | Hard wear inserts |
| Invar 36 | ~1.2–1.6 | ~10 | Low-expansion datum structures |
| Alumina ceramic | ~7–8 | ~25–30 | Hot-contact pads, insulators |
| Borosilicate glass | ~3.3 | ~1.1 | Rare in tooling; metrology references |
| Glass-ceramic (zero-expansion grades) | ~0 ± 0.1 | ~1.5 | Metrology, ultra-stable reference parts |
| CFRP, unidirectional, along fibers | ~ −1 to +2 (layup dependent) | Varies widely | Long, stiff, near-zero-growth booms |
| CFRP, transverse to fibers | ~25–40 | Low | Large mismatch to the fiber direction |
| ABS, nylon, POM (acetal) | ~70–110 | ~0.2–0.4 | Printed or molded fingers, large growth |
| PEEK (unfilled) | ~45–50 | ~0.25 | High-temperature polymer |
| PTFE | ~100–170 | ~0.25 | Low friction, large growth and creep |
| Polyurethane elastomer | ~100–200 | ~0.2 | Pads, cups |
| Silicone rubber | ~250–300 | ~0.2–0.3 | Soft pads, cups |

**Key Points**

- A common tooling trap is combining an aluminum body ($\approx 23.6$), steel pins or rails ($\approx 11.7$), and a polymer pad ($\approx 100$) in one chain. Each grows at a different rate.
- Fillers (glass fiber, carbon fiber) reduce polymer CTE and can introduce anisotropy aligned with the flow or print direction.

#### 2.3 Composite and Layered Materials

For a unidirectional fiber composite, a standard rule-of-mixtures-style estimate for the longitudinal CTE (Schapery) is:

$$\alpha_L \approx \frac{E_f\alpha_f V_f + E_m\alpha_m V_m}{E_f V_f + E_m V_m}$$

where $E$, $\alpha$, and $V$ are the modulus, CTE, and volume fraction of fiber ($f$) and matrix ($m$). Stiff, low-expansion fibers dominate the longitudinal value, which is why carbon fibers give a near-zero CTE along the fibers. Transverse and shear CTEs are matrix-dominated and larger, so multi-ply layups are designed to balance or tune the net CTE. Laminate CTE is layup-dependent and is best taken from classical laminate analysis or supplier data.

#### 2.4 Non-Thermal Dimensional Drift That Looks Thermal

- **Moisture swelling:** Nylon and some other polymers absorb water and grow measurably. Humidity cycling can be mistaken for temperature drift.
- **Creep and stress relaxation:** Polymers under clamp load shrink or relax faster at elevated temperature.
- **Dimensional instability:** Cast or welded structures that were not stress-relieved can move slowly with thermal cycling.

#### 2.5 Cryogenic and Very Low-Temperature Behavior

Below room temperature, $\alpha$ decreases and tends toward zero near absolute zero, so a constant-$\alpha$ extrapolation overestimates contraction. Integrated contraction data (total fractional length change from 293 K to the operating temperature) should be used. As an order of magnitude [Approximate], total contraction from room temperature to liquid-nitrogen temperature (77 K) is on the order of 0.2–0.3% for steels and about 0.4% for aluminum alloys. Many polymers and elastomers become brittle, and some steels lose toughness (ductile-to-brittle transition).

---

### 3. Free versus Constrained Expansion and Thermal Stress

A free body changes size without stress. When expansion is prevented, mechanical strain cancels thermal strain. The total strain relation is:

$$\varepsilon = \frac{\sigma}{E} + \alpha\Delta T$$

Fully restrained, uniaxial (total strain zero):

$$\sigma = -E\alpha\Delta T$$

Negative values are compressive (heating a restrained bar). Fully restrained plate in biaxial stress and fully constrained solid in triaxial stress:

$$\sigma = -\frac{E\alpha\Delta T}{1-\nu}, \qquad \sigma = -\frac{E\alpha\Delta T}{1-2\nu}$$

If the support is elastic rather than rigid, with axial stiffness of the bar $k_b = EA/L$ and support stiffness $k_s$ in series, the thermally induced force is:

$$F = \frac{\alpha\Delta T L}{\dfrac{1}{k_b} + \dfrac{1}{k_s}}$$

This is smaller than the rigid-restraint value, so compliance in the load path reduces thermal force.

**Thermal shock merit index:** For brittle components (ceramic insulating pads, glass, some hardened wear inserts), a common figure of merit for sudden surface temperature change is:

$$R = \frac{\sigma_f(1-\nu)}{E\alpha}$$

Higher $R$ indicates better resistance to thermal shock cracking. It ranks materials, and the real critical temperature difference also depends on the Biot number and geometry.

**Example**

A steel clamp bar (10 mm × 10 mm, $A = 100$ mm²) is rigidly restrained between two supports and heated by 50 K. With $E = 200$ GPa and $\alpha = 11.7\times10^{-6}$/K:

$$\sigma = E\alpha\Delta T = 200{,}000 \times 11.7\times10^{-6} \times 50 = 117\ \text{MPa (compressive)}$$



$$F = \sigma A = 117 \times 100 = 11.7\ \text{kN}$$

This is large enough to cause buckling of a slender bar, yield in softer materials, or overload bolts and bearings. The same bar in an aluminum frame would instead see preload changes from differential expansion (Section 4.2).

---

### 4. Differential Expansion

#### 4.1 Pins, Bores, Bushings, and Sliding Fits

For a shaft of diameter $D$ in a hole of the same nominal diameter, with a uniform temperature change $\Delta T$:

$$C(T) = C_{20} + \left(\alpha_{hole} - \alpha_{shaft}\right) D\,\Delta T$$

An aluminum housing around a steel pin opens the clearance when heated and closes it when cooled. The opposite materials give the opposite behavior.

For a **press fit** with an aluminum outer part around a steel inner part, heating reduces interference. For the same assembly cooled, interference rises. For a **shrink fit assembly**, heating the outer part to create temporary clearance requires:

$$\Delta T_{assembly} \approx \frac{\delta_{interference} + c_{assembly}}{\alpha D}$$

where $\delta_{interference}$ is the diametral interference and $c_{assembly}$ is the desired temporary clearance. For example, a steel bore of Ø20 mm with 0.025 mm interference and 0.015 mm assembly clearance needs $\Delta T \approx 0.040/(11.7\times10^{-6}\times20) \approx 171$ K above the inner part's temperature. The heated temperature must remain below any tempering or distortion limits.

**Example**

A steel piston (Ø50 mm) slides in an aluminum bore with 0.020 mm diametral clearance at 20 °C. The tool enters a −20 °C cold store ($\Delta T = -40$ K).

- Bore change: $23.6\times10^{-6}\times50\times(-40) = -0.0472$ mm
- Piston change: $11.7\times10^{-6}\times50\times(-40) = -0.0234$ mm
- New clearance: $0.020 - 0.0472 + 0.0234 = -0.0038$ mm

The result is a slight interference, so the sliding fit will bind. Design options include a larger room-temperature clearance, matching the materials, or using a bushing of the same material as the piston.

#### 4.2 Bolted Joints

When the clamped members and the bolt have different CTEs, the preload changes with temperature. For a bolt with stiffness $k_b$, clamped-member stiffness $k_m$, grip length $L_g$, and member and bolt CTEs $\alpha_m$ and $\alpha_b$:

$$\Delta F = \frac{\left(\alpha_m - \alpha_b\right)L_g\,\Delta T}{\dfrac{1}{k_b} + \dfrac{1}{k_m}}$$

A positive $\Delta F$ means preload increases (clamped members grow more than the bolt). Heating an aluminum plate held by a steel bolt raises preload, and cooling lowers it and can loosen the joint.

**Example** (stiffness values are assumed for illustration)

Aluminum plate clamped with a steel M6 screw, $L_g = 20$ mm, $\Delta T = +50$ K, $k_b = 2.0\times10^5$ N/mm, $k_m = 6.0\times10^5$ N/mm:

$$\text{mismatch} = (23.6 - 11.7)\times10^{-6}\times20\times50 = 0.0119\ \text{mm}$$



$$\Delta F = \frac{0.0119}{1/(2.0\times10^5) + 1/(6.0\times10^5)} \approx 1.8\ \text{kN}$$

This can be a significant fraction of a typical M6 preload, and it may yield the bolt or cause embedment, after which cooling leaves the joint under-clamped. Mitigations include using Belleville washers or other spring elements, longer grip length, matched materials, thread-locking, and dowels carrying position so the bolts only clamp.

#### 4.3 Bonded and Overmolded Joints

Pads bonded to jaws, polymer sleeves on metal cores, and CFRP tubes bonded into aluminum fittings develop shear stress in the bond line when temperature changes, driven by the CTE mismatch and by the bonded length. Rules of thumb [Inference]:

- Limit bonded length where the CTE mismatch is large, or segment the pad.
- Use a compliant adhesive of adequate thickness for large mismatches (elastomer pad on steel).
- Select fitting materials near the composite's CTE (titanium or Invar-type inserts for CFRP).
- Check adhesive glass transition and service temperature against the operating range.

#### 4.4 Bimetallic Bending

Two bonded layers with different CTEs bend when heated. The curvature $\kappa$ of a bilayer strip (Timoshenko) is:

$$\kappa = \frac{6\left(\alpha_2-\alpha_1\right)\Delta T\,(1+m)^2}{h\left[3(1+m)^2 + (1+mn)\left(m^2 + \dfrac{1}{mn}\right)\right]}$$

where $m = t_1/t_2$ (thickness ratio), $n = E_1/E_2$ (modulus ratio), and $h = t_1 + t_2$. For equal thicknesses and equal moduli this reduces to:

$$\kappa = \frac{3\,\Delta\alpha\,\Delta T}{2h}$$

This applies to coated or laminated fingers, bonded sensors, thin sheet-metal pads, and printed parts with unbalanced layers. It is also the working principle of bimetal thermal switches.

---

### 5. Temperature Gradients and Transient Behavior

#### 5.1 Heat Transfer Modes

| Mode | Governing Relation | Tooling Relevance |
| --- | --- | --- |
| Conduction | $q = -k\,\nabla T$ | Heat flow from a hot workpiece through pads into the jaw and body |
| Convection | $q'' = h_{conv}(T_s - T_\infty)$ | Air cooling, air blast, enclosure heating |
| Radiation | $q'' = \varepsilon\sigma\left(T_s^4 - T_{amb}^4\right)$ (absolute temperatures, $\sigma = 5.67\times10^{-8}$ W/m²K⁴) | Dominant near hot forgings, furnaces, and welds |

Radiation depends on emissivity $\varepsilon$ and on the view factor between hot and receiving surfaces. Polished metal has low emissivity, so it absorbs and emits less radiation than a dark or oxidized surface. Reflective shields exploit this.

#### 5.2 Lumped Thermal Response

When the Biot number is small, a body is approximately uniform in temperature:

$$Bi = \frac{h_{conv}L_c}{k} \ll 0.1, \qquad L_c = \frac{V}{A}$$

Under that condition, the temperature follows a first-order response:

$$T(t) = T_\infty + \left(T_0 - T_\infty\right)e^{-t/\tau}, \qquad \tau = \frac{\rho c_p V}{h_{conv}A}$$

**Example**

An aluminum plate, 20 mm thick with both faces exposed to air at $h_{conv} = 25$ W/m²K, $L_c = 10$ mm, $\rho = 2700$ kg/m³, $c_p = 900$ J/kg·K, $k \approx 167$ W/m·K:

$$Bi = \frac{25\times0.010}{167} \approx 0.0015, \qquad \tau = \frac{2700\times900\times0.010}{25} \approx 972\ \text{s}$$

The time constant is about 16 minutes, so the plate needs roughly 3–5 time constants (nearly an hour) to settle. A tool that is dimensionally stable in a morning test can drift as it warms to equilibrium. Larger, stiffer, or better-insulated bodies are slower still.

#### 5.3 Gradient-Induced Bending

If a beam of thickness $h$ has a linear temperature difference $\Delta T_{grad}$ between its two faces, a free beam bends with curvature:

$$\kappa = \frac{\alpha\,\Delta T_{grad}}{h}$$

For a cantilever of length $L$, the tip deflection is:

$$\delta = \frac{\kappa L^2}{2} = \frac{\alpha\,\Delta T_{grad}L^2}{2h}$$

**Example**

An aluminum finger with $L = 200$ mm, $h = 20$ mm, and 10 K difference between faces (one face toward a heat source):

$$\kappa = \frac{23.6\times10^{-6}\times10}{0.020} = 0.0118\ \text{m}^{-1}, \qquad \delta = \frac{0.0118\times0.200^2}{2} = 2.36\times10^{-4}\ \text{m} \approx 0.236\ \text{mm}$$

Because $\delta \propto L^2/h$, long, thin members are especially sensitive. Mitigation includes shielding the hot side, symmetrical heating, thicker or stiffer sections, and low-CTE materials.

---

### 6. Effects on TCP Accuracy

The tool center point (TCP) is the working point of the tool relative to the robot flange. Thermal effects shift it through several mechanisms:

| Mechanism | Scale | Typical Remedy |
| --- | --- | --- |
| Tool length growth $\Delta L = \alpha L\Delta T$ | Grows with tool length | Low-CTE materials, TCP recalibration, temperature compensation |
| Gradient bending of arms | Grows with $L^2/h$ | Shielding, symmetric design |
| Interface play changes (pilot/dowel fits with mismatched CTE) | Re-mating repeatability | Matching materials, kinematic location |
| Robot-structure thermal drift (links, gearboxes, encoders) | Depends on robot model | Warm-up routine, vendor thermal compensation where available [Unverified] |
| Sensor and probe drift | Sensor-specific | Temperature-compensated sensors, zeroing at operating temperature |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="100%" role="img" aria-label="Thermal growth of tool length shifts the TCP">
<title>Thermal Growth of Tool Length Shifts the TCP (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Thermal Growth of Tool Length Shifts the TCP (svg_diagram)</text>
<rect x="110" y="40" width="140" height="24" fill="#cfe3ff" stroke="currentColor" />
<text x="180" y="57" text-anchor="middle" font-size="11" fill="#111111">Robot flange</text>
<rect x="160" y="64" width="40" height="140" fill="#ffe3b3" stroke="currentColor" />
<text x="180" y="140" text-anchor="middle" font-size="11" fill="#111111">Tool</text>
<circle cx="180" cy="204" r="4" fill="currentColor" />
<text x="180" y="226" text-anchor="middle" font-size="11" fill="currentColor">TCP at 20 °C</text>
<line x1="100" y1="64" x2="100" y2="204" stroke="currentColor" stroke-width="1" marker-start="url(#tarr)" marker-end="url(#tarr)" />
<text x="92" y="138" text-anchor="end" font-size="11" fill="currentColor">L0</text>
<text x="180" y="252" text-anchor="middle" font-size="12" fill="currentColor">Reference state</text>
<rect x="390" y="40" width="140" height="24" fill="#cfe3ff" stroke="currentColor" />
<text x="460" y="57" text-anchor="middle" font-size="11" fill="#111111">Robot flange</text>
<rect x="440" y="64" width="40" height="150" fill="#ffd0c4" stroke="currentColor" />
<text x="460" y="140" text-anchor="middle" font-size="11" fill="#111111">Hot tool</text>
<circle cx="460" cy="214" r="4" fill="currentColor" />
<text x="460" y="236" text-anchor="middle" font-size="11" fill="currentColor">TCP shifted by ΔL</text>
<line x1="300" y1="204" x2="580" y2="204" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<text x="305" y="198" font-size="10" fill="currentColor">TCP position at 20 °C</text>
<line x1="540" y1="204" x2="540" y2="214" stroke="currentColor" stroke-width="1" marker-start="url(#tarr)" marker-end="url(#tarr)" />
<text x="548" y="214" font-size="11" fill="currentColor">ΔL = α L ΔT</text>
<text x="460" y="252" text-anchor="middle" font-size="12" fill="currentColor">Heated state (growth exaggerated)</text>
<text x="320" y="285" text-anchor="middle" font-size="11" fill="currentColor">Aluminum, L = 300 mm, ΔT = +20 K gives ΔL ≈ 0.14 mm</text>
</svg>

**Example**

TCP drift for a 300 mm tool length and a 20 K rise, using $\Delta L = \alpha L\Delta T$:

| Tool Material | $\alpha$ (10⁻⁶/K) | $\Delta L$ (mm) |
| --- | --- | --- |
| Aluminum 6061 | 23.6 | 0.142 |
| Stainless 304 | 17.3 | 0.104 |
| Carbon steel | 11.7 | 0.070 |
| Ti-6Al-4V | 8.6 | 0.052 |
| Invar 36 | 1.3 | 0.008 |
| CFRP (axial) | ~0.5 | ~0.003 |

For a precision process (for example, a dispensing nozzle held to ±0.05 mm), an aluminum tool is outside the budget on a 20 K swing, while steel is borderline.

**Athermalized (compensated) design:** Two materials arranged in opposition so that growth cancels at the working point need:

$$\alpha_1 L_1 = \alpha_2 L_2$$

For a 200 mm steel mount ($\alpha = 11.7$) opposed by an aluminum extension ($\alpha = 23.6$), the required aluminum length is $L_2 = 200\times11.7/23.6 \approx 99$ mm. This assumes both elements are at the same temperature and the stiffness penalty is acceptable. In real tools, gradients and different thermal time constants make perfect compensation difficult, so it is verified by test.

---

### 7. Temperature-Dependent Material Properties

#### 7.1 Metals

- **Modulus:** Elastic modulus decreases as temperature rises, by a few percent per 100 K for steels and more for aluminum [Approximate], so stiffness-critical members (long fingers, booms) deflect more when hot.
- **Strength:** Aluminum alloys such as 6061-T6 lose a substantial fraction of their strength above roughly 150–200 °C and can permanently soften through overaging [Approximate]. Heat-resistant steels and hot-work tool steels (H13 is a typical example) are used for jaws that contact hot workpieces.
- **Hardness and wear:** Hardened steel tempers when it is held above its tempering temperature, which permanently reduces hardness.
- **Thermal fatigue:** Repeated heating and cooling can crack jaws and pads at stress concentrations, particularly on surfaces repeatedly quenched by coolant spray.
- **Cold behavior:** Some steels become brittle at low temperature (ductile-to-brittle transition). Austenitic stainless steels and aluminum alloys generally retain toughness.

#### 7.2 Polymers and Elastomers

Polymers are far more temperature-sensitive than metals. Around the glass transition temperature $T_g$ (amorphous) or near the melting range (semicrystalline), modulus drops, creep accelerates, and CTE increases sharply.

| Material | Approximate Continuous Service Window | Considerations |
| --- | --- | --- |
| PLA (3D printed) | up to ~50–55 °C | Softens quickly, not suitable near heat |
| ABS | up to ~70–80 °C | Common for prototypes, creep under load |
| Nylon (PA6/PA12) | roughly −20 to 80–100 °C | Moisture absorption affects size |
| POM (acetal) | roughly up to 90–100 °C | Good sliding properties, large CTE |
| PEEK | up to ~250 °C | High-temperature structural polymer |
| Polyimide-type laminates | up to ~300 °C | Hot-contact pads, spacers |
| PTFE | up to ~260 °C | Creeps (cold flow) under load |
| NBR (vacuum cups) | about −30 to 100 °C | Hardens in cold |
| Polyurethane (cups, pads) | about −20 to 60–80 °C | Good wear, limited heat range |
| Silicone | about −60 to 200 °C | Wide range, soft, high CTE |
| FKM (fluoroelastomer) | up to ~200 °C | Heat- and chemical-resistant |

These are approximate; the supplier's heat deflection temperature (HDT) or continuous-use temperature rating for the specific compound governs.

#### 7.3 Friction and Lubricants

- Lubricant viscosity changes strongly with temperature. Cold grease stiffens, increasing breakaway friction in slides and gear trains.
- Friction coefficient between pad and workpiece changes with temperature, particularly for elastomers.
- High temperatures can oxidize or evaporate lubricants, so high-temperature greases or dry lubricants are used.

---

### 8. Temperature Effects by Gripper and Sensor Technology

| Technology | Temperature Effects | Mitigation |
| --- | --- | --- |
| Pneumatic gripper | Seal hardening in cold, grease stiffening, exhaust cooling and icing, condensation; piston and bore differential expansion (Section 4.1) | Dry air, appropriate seal compound, fit clearance across range |
| Vacuum cup and generator | Elastomer stiffness and tackiness change, leakage changes with seal hardness, condensation | Choose cup compound for the range (silicone, FKM for heat, softer compounds for cold) |
| Electric gripper | Winding resistance rises with temperature, motor constant and torque capacity drop, lubricant and gear friction change | Duty-cycle limits, thermal derating, heat paths to the body |
| Permanent-magnet gripper | Magnet strength drops with temperature, with possible permanent loss above the grade limit | Grade selection (for example SmCo for heat), thermal shielding |
| Electromagnetic gripper | Coil resistance rises with temperature, holding force decreases for constant voltage, workpiece magnetic permeability falls near the Curie point | Constant-current drive, duty-cycle limits |
| Soft/silicone gripper | Modulus and viscoelastic response shift, large CTE | Characterize at operating temperature |
| Shape-memory-alloy (SMA) gripper | Actuation is temperature-driven, response limited by cooling rate | Forced cooling, account for ambient temperature in transition design |
| Force-torque and load sensors | Zero and sensitivity drift with temperature | Datasheet temperature coefficients, zeroing at operating temperature, compensation |
| Encoders, vision, proximity sensors | Drift, thermal expansion of mounts and lens assemblies | Thermal isolation, rigid athermal mounts |

Relevant relations:

**Copper winding resistance:**

$$R(T) = R_{20}\left[1 + 0.00393\,(T - 20)\right]$$

At a winding temperature of 100 °C, resistance is about 31% higher than at 20 °C. For a voltage-driven coil, current and force fall accordingly.

**Permanent-magnet remanence (reversible loss):**

$$B_r(T) = B_{r,20}\left[1 + \alpha_{Br}\,(T - 20)\right]$$

With $\alpha_{Br} \approx -0.12\ \%/\text{K}$ for NdFeB [Approximate, grade-dependent], remanence at 80 °C is about 7% lower than at 20 °C. Above the grade's maximum operating temperature, partial irreversible demagnetization can occur. Samarium-cobalt grades have a smaller temperature coefficient and a higher temperature limit [Approximate].

**Pneumatic gas law:** For a fixed volume, $p_1/T_1 = p_2/T_2$ with absolute quantities, so a sealed volume's pressure changes with temperature. Regulated systems hold line pressure and hence force $F = pA$ roughly constant, but valve response, seal friction, and air density vary.

---

### 9. Handling Hot and Cold Workpieces

#### 9.1 Heat Load on the Gripper

**Example**

A steel billet at 1100 °C (1373 K) with emissivity $\varepsilon = 0.8$ radiates to ambient at 20 °C (293 K):

$$q'' = \varepsilon\sigma\left(T_s^4 - T_{amb}^4\right) \approx 0.8\times5.67\times10^{-8}\times\left(1373^4 - 293^4\right) \approx 1.6\times10^{5}\ \text{W/m}^2$$

That is about 160 kW/m² leaving the billet surface before accounting for the view factor to the gripper. The gripper receives a fraction of this by radiation and also receives conduction through contact. Cumulative heating over repeated cycles can exceed the jaw's thermal capacity unless it is cooled.

#### 9.2 Workpiece Shrinkage While Held

A hot workpiece contracts while it cools. For a steel billet of Ø60 mm cooling by 200 K during handling, using an elevated-temperature CTE of about $14\times10^{-6}$/K [Approximate]:

$$\Delta D = 14\times10^{-6}\times60\times200 \approx 0.17\ \text{mm}$$

Consequences:

- **External grip (jaws closing on the outside):** The workpiece shrinks away from the jaws and grip force falls, so the gripper needs compliance or force control.
- **Internal grip (expanding mandrel inside a bore):** The workpiece shrinks onto the mandrel, force rises, and release can fail or jam.
- **Stroke and centering:** The jaw stroke and locating features must accommodate the full size range from hot to cool.

#### 9.3 Thermal Protection Strategies

| Strategy | Principle | Notes |
| --- | --- | --- |
| High-temperature contact pads | Withstand local contact temperature | Ceramic-fiber, mica-based, or high-temperature polymer inserts, within their ratings |
| Insulating standoffs (thermal breaks) | Reduce conduction into the body | Low-conductivity materials such as titanium or ceramic standoffs |
| Reflective heat shields | Reduce radiative load | Polished metal or coated shields, with an air gap |
| Forced air cooling | Convective removal | Air blast through the jaws, watch for blowing scale and for local cooling distortion |
| Liquid-cooled jaws | High heat removal | Needs hoses, fittings, leak management, and dry-break couplings |
| Sacrificial or replaceable pads | Limit wear and damage | Quick-change features, wear monitoring |
| Duty-cycle management | Time for cooling between picks | Dwell time, rotating between two grippers |
| Temperature monitoring | Thermocouple or IR sensor | IR readings depend on emissivity, so calibrate for the surface |

**Operator safety:** Burn thresholds depend on surface material and contact duration. ISO 13732-1 gives guidance for assessing hot-surface contact. Hot tooling needs guarding, signage, or cool-down procedures.

---

### 10. Including Thermal Terms in Tolerance Stack-Ups

A tolerance stack-up is an analysis that accumulates dimensional variation along a chain of contributors to predict a closure such as a gap or clearance. Temperature adds a contribution to each member. For a one-dimensional chain with signed members $s_i = \pm1$, nominal lengths $N_i$, CTEs $\alpha_i$, and member temperatures $T_i$:

$$C(T) = \sum_i s_i N_i\left[1 + \alpha_i\left(T_i - 20\right)\right]$$



$$\Delta C = \sum_i s_i N_i\,\alpha_i\,\Delta T_i$$

When all members share one temperature, only the differential terms matter. Thermal terms are normally systematic (they shift the mean in the same direction for every assembly at a given temperature), so they are usually added algebraically to the mean closure shift rather than combined by root-sum-square, which models independent random variation. This is an accepted engineering practice rather than a universal rule.

**Example**

A parallel gripper has an aluminum body with stop spacing $S = 100$ mm, steel jaws of 20 mm each, and an ABS workpiece 56 mm wide (assumed $\alpha = 90\times10^{-6}$/K). The open clearance closure is $C = S - J_1 - J_2 - P = 4.00$ mm at 20 °C. At 35 °C ($\Delta T = +15$ K):

| Member | Sign | $\Delta$ (mm) |
| --- | --- | --- |
| Stop spacing (aluminum) | + | $+100\times23.6\times10^{-6}\times15 = +0.0354$ |
| Jaw 1 (steel) | − | $-20\times11.7\times10^{-6}\times15 = -0.0035$ |
| Jaw 2 (steel) | − | $-0.0035$ |
| Workpiece (ABS) | − | $-56\times90\times10^{-6}\times15 = -0.0756$ |
| **Total** |  | **−0.0472** |

The closure shifts from 4.000 mm to about 3.953 mm. The polymer workpiece dominates the thermal shift, which is a result the dimensional tolerances alone would not reveal.

**Key Points**

- Include a thermal contribution whenever the temperature range multiplied by the CTE and length (or CTE mismatch and length) is comparable to the tolerance being verified.
- Members may be at different temperatures, so use member temperatures and not just ambient where gradients are plausible.
- Dimensional inspection at 20 °C and operation at another temperature are two separate states and both should be analyzed.

---

### 11. Design Strategies

```mermaid
flowchart TD
    A["Define operating temperature range and heat sources"] --> B["Identify temperature-sensitive requirements: TCP, clearances, grip force, material limits"]
    B --> C["Estimate temperature field: steady state, transient, gradients"]
    C --> D["Compute thermal growth, stress, and differential expansion"]
    D --> E{"Requirements met across the range?"}
    E -- "No" --> F["Apply strategy: material change, symmetry, floating joints, insulation, cooling, compensation"]
    F --> C
    E -- "Yes" --> G["Add thermal terms to tolerance stack-up"]
    G --> H["Validate by thermal soak and drift testing"]
    H --> I["Document operating envelope and warm-up procedure"]
```

| Strategy | Technique | Tooling Example |
| --- | --- | --- |
| Material selection | Use low-CTE materials where length and accuracy matter | CFRP booms, Invar or titanium datum inserts |
| Material matching | Make mating parts the same material or similar CTE | Steel pins in steel plates, aluminum bushing in aluminum housing |
| Symmetric layout | Let growth radiate from a thermal center so centering is preserved | Parallel gripper jaws growing equally about the body centerline |
| Fixed and floating supports | Fix one location and let the other float | Round dowel plus slotted or diamond dowel along the expansion direction |
| Kinematic mounting | Constrain exactly six degrees of freedom so growth does not cause stress | Three-point or flexure mounts for sensors and cameras |
| Flexures and compliance | Absorb growth elastically | Flexure mounts, spring-loaded pads |
| Expansion gaps | Leave room for growth | Gaps between plates and frames |
| Thermal isolation | Reduce heat flow into precision members | Titanium or ceramic standoffs, reflective shields |
| Active cooling | Remove heat from jaws or body | Water or air circuits |
| Passive compensation | Opposing-material lengths | Compensated tool mounts ($\alpha_1L_1 = \alpha_2L_2$) |
| Software compensation | Temperature sensors with growth model | TCP offset update from thermocouple reading |
| Warm-up and soak routines | Stabilize before production | Run a warm-up program, then calibrate |
| Preload management | Springs in bolt stacks | Belleville washers |
| Temperature-rated components | Match seals, grease, magnets to the range | FKM seals, high-temperature grease, SmCo magnets |

**Practical guidance**

- Place the thermal center (the point that does not move) at the functional datum, such as the pilot on a robot flange, so growth does not move the interface.
- Avoid combining a stiff, long, restrained member with a high-CTE neighbor, since that is the configuration that produces the largest thermal forces.
- Keep adhesive-bonded dissimilar-material joints short, or make them compliant.
- Use temperature-compensated sensors and zero them at operating temperature.

---

### 12. Calculation Script

```python
T_REF = 20.0  # degC, ISO 1 reference temperature

alpha = {  # 1/K, approximate room-temperature values; vary by grade
    "Aluminum 6061": 23.6e-6,
    "Steel (carbon)": 11.7e-6,
    "Stainless 304": 17.3e-6,
    "Ti-6Al-4V": 8.6e-6,
    "Invar 36": 1.3e-6,
    "CFRP (axial)": 0.5e-6,
}

def delta_L(a, L_mm, dT):
    """Free linear growth in mm."""
    return a * L_mm * dT

def clearance_after(c0_mm, D_mm, a_hole, a_shaft, dT):
    """Diametral clearance after a uniform temperature change."""
    return c0_mm + (a_hole - a_shaft) * D_mm * dT

print("TCP drift, L = 300 mm, dT = +20 K")
for name, a in alpha.items():
    print(f"  {name:<15s} {delta_L(a, 300, 20):.4f} mm")

# 1) Sliding fit in a cold store
c = clearance_after(0.020, 50, 23.6e-6, 11.7e-6, -40)
print(f"Clearance at -20 C: {c:.4f} mm")

# 2) Fully restrained steel bar
E_steel = 200e3                      # MPa
sigma = E_steel * 11.7e-6 * 50       # MPa
force = sigma * 100                  # N (A = 100 mm^2)
print(f"Constrained steel bar, dT = 50 K: sigma = {sigma:.1f} MPa, F = {force/1000:.1f} kN")

# 3) Bolt preload change, aluminum plate with steel screw
k_b, k_m = 2.0e5, 6.0e5              # N/mm (assumed)
mismatch = (23.6e-6 - 11.7e-6) * 20 * 50   # mm
dF = mismatch / (1/k_b + 1/k_m)
print(f"Bolt preload change: {dF:.0f} N")

# 4) Finger bending from a through-thickness gradient
kappa = 23.6e-6 * 10 / 0.020         # 1/m
tip = kappa * 0.200**2 / 2 * 1e3     # mm
print(f"Finger tip deflection from 10 K gradient: {tip:.3f} mm")

# 5) Lumped thermal time constant of an aluminum plate
tau = 2700 * 900 * 0.010 / 25
biot = 25 * 0.010 / 167
print(f"Lumped time constant: {tau:.0f} s, Biot = {biot:.4f}")
```

**Output**

```plaintext
TCP drift, L = 300 mm, dT = +20 K
  Aluminum 6061   0.1416 mm
  Steel (carbon)  0.0702 mm
  Stainless 304   0.1038 mm
  Ti-6Al-4V       0.0516 mm
  Invar 36        0.0078 mm
  CFRP (axial)    0.0030 mm
Clearance at -20 C: -0.0038 mm
Constrained steel bar, dT = 50 K: sigma = 117.0 MPa, F = 11.7 kN
Bolt preload change: 1785 N
Finger tip deflection from 10 K gradient: 0.236 mm
Lumped time constant: 972 s, Biot = 0.0015
```

---

### 13. Measurement and Validation

| Method | Purpose | Notes |
| --- | --- | --- |
| Thermocouples and RTDs | Measure member temperatures | Mount at representative locations, including near heat sources |
| Infrared thermography | Surface temperature maps and hot spots | Accuracy depends on emissivity and reflections |
| Thermal chamber testing | Verify function over the range | Soak long enough for the slowest time constant |
| Repeated TCP probing over time | Quantify drift during warm-up and duty cycle | Use a touch probe, laser tracker, or fixed reference artifact |
| Dilatometry and thermomechanical analysis | Measure material CTE | ASTM E228 (push-rod dilatometry of solids), ASTM E831 (thermomechanical analysis), ASTM D696 (plastics CLTE), ISO 11359 (thermomechanical analysis of plastics) |
| Heat deflection testing | Polymer temperature capability | ASTM D648, ISO 75 |
| Robot performance testing | Characterize robot repeatability and drift | ISO 9283; test warm-up conditions per the standard and manufacturer |
| Inspection at reference temperature | Dimensional verification | ISO 1 (20 °C); soak parts or apply CTE-based compensation |

**Key Points**

- Long thermal time constants mean a drift test must run for hours, not minutes.
- Test the extremes, including cold start, hot soak, and worst-case duty cycle, and test the transitions between them.
- Behavior in real systems varies with airflow, mounting, and workpiece heat input, so prediction should be confirmed by measurement.

---

### 14. Common Mistakes and Review Checklist

**Common mistakes**

- Calculating growth from ambient temperature only when the tool body is heated by a process or by motor losses.
- Assuming steel and aluminum parts in the same assembly expand together.
- Rigidly restraining a long member between two supports.
- Pressing or bonding dissimilar materials without checking fit changes over the temperature range.
- Using a sliding fit with a very small clearance across a wide temperature range.
- Using a constant CTE at cryogenic or high temperatures.
- Neglecting moisture swelling of nylon or composite components.
- Calibrating the TCP while the tool is cold and then operating hot.
- Selecting elastomers, magnets, and lubricants without checking the temperature limits.
- Ignoring workpiece shrinkage while it is held.
- Using radiative cooling shields with a surface that has high emissivity.

**Review checklist**

1. What is the minimum and maximum temperature of each component, and how fast does it change?
2. Which requirements (TCP, fit clearance, preload, grip force) are sensitive to that range?
3. Are materials in mating features matched, or is the mismatch quantified?
4. Does every long or restrained member have room or compliance for growth?
5. Is there a fixed datum or thermal center, with the other locations floating?
6. Are seals, lubricants, polymers, magnets, and sensors rated for the range?
7. Has the thermal contribution been included in the tolerance stack-up?
8. Is there a plan for warm-up, calibration, and temperature compensation?
9. Has the design been verified by a thermal soak and drift test?

---

**Conclusion**

Thermal expansion and temperature effects determine whether an end-effector holds its accuracy and function outside the controlled conditions of a drawing's 20 °C reference. The core relations are simple: $\Delta L = \alpha L\Delta T$ for free growth, $\sigma = E\alpha\Delta T$ for restrained growth, differential terms $\Delta\alpha\,L\,\Delta T$ for mismatched materials, and $\kappa = \alpha\Delta T_{grad}/h$ for gradient bending. The design challenge lies in applying them to real tooling: long lever arms, mixed aluminum, steel, polymer, and composite members, heat sources from motors and processes, and slow transients. Good practice is to define the operating temperature envelope early, choose or match materials deliberately, give growth a path through fixed-and-floating supports and compliance, protect against heat with insulation and cooling, add thermal terms to the tolerance stack-up, and confirm the result with thermal soak and drift testing. All property values in this reference are approximate and should be replaced with supplier data for the actual materials and temperatures involved.

**Related Topics**

- Tolerance stack-up with thermal contributions and Monte Carlo temperature sampling
- Materials selection for end-effectors: aluminum, steels, titanium, composites, and polymers
- Kinematic coupling and flexure design for thermally stable interfaces
- Fits and interference calculations, including shrink-fit and press-fit design
- Bolted-joint preload and thermal loading
- Heat transfer analysis and finite element thermo-mechanical simulation
- Hot-handling gripper design (forging, casting, injection molding take-out)
- Cryogenic and cold-chain gripper design
- Elastomer and vacuum cup selection across temperature
- Motor thermal modeling and derating for electric grippers
- TCP calibration, robot thermal drift, and compensation methods
- Thermal management of sensors, cameras, and force-torque sensors
- Thermal safety: hot-surface guarding and burn thresholds