## Noncontact Gripper Selection for Thin and Fragile Parts

### Overview

Thin and fragile parts include silicon wafers, thin and ultra-thin glass, solar cells, battery electrode sheets, polymer films, metal foils, and delicate electronic components. They fail by chipping, cracking, scratching, contamination, or deformation. A **noncontact gripper** supports the part with a pressure field (air flow or sound) instead of a clamp or a vacuum seal, so the pick surface is not touched, or touched only at controlled edge locations.

Selection is not a matter of choosing the "most gentle" technology. Each noncontact method has a different payload range, tolerance for part shape, lateral restraint, air consumption, and cleanliness profile. Four technologies are compared here:

- **Bernoulli/Coanda grippers.** Radial air flow through a thin gap between the gripper face and the part creates a low-pressure region and a stable stand-off.
- **Vortex grippers.** Tangential air injection into a shallow cup creates a swirling flow with a low-pressure core.
- **Acoustic near-field levitation (NFAL).** A vibrating plate squeezes a micrometer-scale air film, producing a net overpressure that floats a flat part.
- **Acoustic standing-wave levitation and phased arrays.** Ultrasound traps very small objects at pressure nodes.

Electroadhesion is included in the comparison as a low-contact alternative, although it normally touches the part surface through a dielectric layer.

**Key Points**

- Thin parts are most at risk from bending stress under local pressure and from flutter, not from the grip force itself. Stress under a given pressure scales as $1/t^2$ and deflection as $1/t^3$.
- The gap between gripper and part is small (tens to hundreds of micrometers), so part deflection can be comparable to the gap.
- Noncontact grippers provide weak lateral restraint, so edge pins, rings, or guides are normally needed and must themselves be gentle.
- Air consumption, particle generation, electrostatic charge, and part temperature can matter as much as lift capacity.
- Selection should combine screening calculations, a weighted decision matrix, and a physical validation test on the real part.

### Failure Mechanisms to Design Against

| Failure Mechanism | Typical Cause | Selection Implication |
| --- | --- | --- |
| Surface scratching or marking | Contact with gripper face or pads | Prefer true noncontact on the active surface |
| Edge chipping | Contact at edge guides, impact at release | Soft edge contact, controlled approach and release |
| Microcracks from bending | Local pressure gradients, large unsupported span, thin part | Distribute support, limit pressure, check span |
| Flutter and part touchdown | Part deflection comparable to gap | Choose a technology and pressure level suited to part stiffness |
| Particle contamination | Contact wear, unfiltered air, turbulent jets | Filtered air, low-wear materials, cleanroom-rated design |
| Electrostatic discharge or attraction | Dry airflow on insulators | Ionization, grounded components |
| Thermal damage or shock | Hot parts, gripper heating, cold air jets | Heat-resistant gripper materials, controlled air temperature |
| Part drop | Loss of air or power, acceleration beyond capacity | Supply monitoring, catch features, acceleration limits |

### Technology Landscape

| Technology | How It Holds the Part | Strengths | Limitations |
| --- | --- | --- | --- |
| Bernoulli/Coanda | Radial gap flow lowers pressure; stable stand-off | Mature, simple, good for rigid flat parts | Continuous air flow; limited lateral restraint; sensitive to gap leakage |
| Vortex | Centrifugal low-pressure core from swirl | Often better with light, flexible sheets | Continuous air flow; moderate lift per unit area |
| Acoustic NFAL | Squeeze-film overpressure under a vibrating plate | Very low air use; very clean; very small gap | Needs flat, smooth parts and micrometer gaps; less mature |
| Acoustic standing-wave / arrays | Radiation force traps small objects at nodes | Handles tiny parts; programmable | Very small payload; very high sound pressure; soft lateral stiffness |
| Electroadhesion (low-contact comparison) | Electrostatic attraction through a dielectric layer | Strong lateral hold; very low power | Contacts the part; residual charge; not noncontact in the strict sense |

The suitability judgments in this table are typical industry guidance and vary with manufacturer and geometry. Verify with supplier data for a specific part.

### Selection Criteria

**Part properties.**

- Mass, area, thickness, and stiffness (modulus times thickness cubed).
- Flatness and warp, including bow and edge curl.
- Surface finish and porosity (porous or perforated parts leak flow).
- Surface sensitivity: scratch, particle, residue, and electrostatic limits.
- Thermal state: ambient, hot after process, or cold.
- Edge exclusion zones, where contact is allowed at the perimeter.

**Process properties.**

- Orientation (horizontal, vertical, inverted) and the acceleration profile.
- Cycle time and release timing.
- Cleanroom class and compressed-air purity requirements.
- Available air supply, noise limits, and energy cost.
- Positioning accuracy required at pick and place.

**Gripper properties.**

- Lift capacity per unit area and per gripper.
- Stand-off and sensitivity to gap.
- Intrinsic lateral restraint.
- Sensing options for presence and gap.
- Maturity, cost, and maintenance.

### Screening Calculations

#### Required Lift

The required lift from $N$ grippers for a part of mass $m$, with safety factor $S_F$ and vertical acceleration $a_v$:

$$F_{req,each} = \frac{S_F\, m\,(g + a_v)}{N}$$

The mean pressure each gripper applies over its area $A_g$ is:

$$\bar q = \frac{F_{req,each}}{A_g}$$

#### Local Pressure Bending

A simplified screening model treats the loaded region under one gripper as a circular plate of radius $R$, clamped at the edge, under uniform pressure $q$. The maximum stress and center deflection are:

$$\sigma_{max} = \frac{3\,q\,R^2}{4\,t^2}, \qquad w_{max} = \frac{q\,R^4}{64\,D}, \qquad D = \frac{E\,t^3}{12\,(1-\nu^2)}$$

Here $t$ is thickness, $E$ is Young's modulus, and $\nu$ is Poisson's ratio. This is a rough screening model for judging sensitivity, not a stress analysis. [Inference] The real part is not truly clamped, and the pressure is not uniform, so use finite-element analysis or measurement for critical parts.

#### Self-Weight Sag Between Supports

For a strip of the part simply supported between two support rows a distance $L$ apart, in cylindrical bending and per unit width:

$$\delta = \frac{5\,w\,L^4}{384\,E'\,I}, \qquad \sigma = \frac{w\,L^2}{8\,S}$$

with $w = \rho g t$, $E' = E/(1-\nu^2)$, $I = t^3/12$, and $S = t^2/6$. Sag grows with the fourth power of span and stress with the square, so doubling the support spacing multiplies sag by 16.

#### Stand-off Compatibility

The part's deflection under the gripper pressure must remain well below the working gap. If $w_{max}$ approaches the gap, the part touches the gripper or flutters. This condition often rules out a technology for ultra-thin parts, even when the lift force is adequate.

#### Air Consumption

For nozzles at gauge pressure above roughly 0.9 bar the flow is choked, and the mass flow is:

$$\dot m = C_d\, 0.0404\,\frac{A\,p_0}{\sqrt{T_0}}$$

with $A$ in m², absolute supply pressure $p_0$ in Pa, $T_0$ in K, and $\dot m$ in kg/s. The constant 0.0404 applies to air.

(svg_diagram) The figure below shows how support spacing sets the sag of a thin plate held by two noncontact grippers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Thin plate sag between noncontact grippers (svg_diagram)">

<title>Thin Plate Sag Between Noncontact Grippers (svg_diagram)</title>

<rect x="0" y="0" width="640" height="300" fill="`#ffffff`" />

<text x="320" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="`#222222`">Thin Plate Sag Between Noncontact Grippers (svg_diagram)</text>



<rect x="180" y="118" width="50" height="30" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<rect x="410" y="118" width="50" height="30" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<text x="205" y="108" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Gripper</text>

<text x="435" y="108" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Gripper</text>



<path d="M100,186 Q150,168 205,166 Q320,224 435,166 Q490,168 540,186" fill="none" stroke="`#6c7a89`" stroke-width="5" />

<text x="560" y="190" font-family="sans-serif" font-size="12" fill="`#222222`">Thin plate</text>



<line x1="205" y1="162" x2="205" y2="152" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrSel2)" />

<line x1="435" y1="162" x2="435" y2="152" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrSel2)" />



<line x1="260" y1="196" x2="260" y2="226" stroke="`#c0392b`" stroke-width="2" marker-end="url(#arrSel3)" />

<line x1="320" y1="204" x2="320" y2="234" stroke="`#c0392b`" stroke-width="2" marker-end="url(#arrSel3)" />

<line x1="380" y1="196" x2="380" y2="226" stroke="`#c0392b`" stroke-width="2" marker-end="url(#arrSel3)" />

<text x="320" y="252" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#c0392b`">self-weight w</text>



<line x1="320" y1="166" x2="320" y2="195" stroke="`#333333`" stroke-width="1" stroke-dasharray="3 3" />

<text x="330" y="182" font-family="sans-serif" font-size="12" fill="`#222222`">sag δ</text>



<line x1="205" y1="280" x2="435" y2="280" stroke="`#333333`" stroke-width="1.5" marker-start="url(#arrSel1)" marker-end="url(#arrSel1)" />

<text x="320" y="274" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">support span L (sag grows as L^4)</text>

<text x="248" y="148" font-family="sans-serif" font-size="11" fill="`#1e6b3a`">stand-off gap</text>

</svg>

### Weighted Decision Matrix

A weighted decision matrix converts the selection criteria into a transparent ranking. The scores below are **subjective, illustrative values** [Inference] on a scale of 1 (poor) to 5 (excellent). They must be replaced with supplier data and project-specific weights.

| Technology | Damage | Payload | Flex Tol. | Lateral | Air Eff. | Clean | Maturity | Small Parts |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Bernoulli/Coanda | 4 | 4 | 3 | 2 | 2 | 4 | 5 | 2 |
| Vortex | 4 | 3 | 4 | 2 | 2 | 4 | 4 | 3 |
| Acoustic NFAL | 5 | 3 | 2 | 2 | 5 | 5 | 2 | 2 |
| Acoustic levitation | 5 | 1 | 1 | 2 | 4 | 4 | 2 | 5 |
| Electroadhesion | 3 | 3 | 4 | 5 | 5 | 3 | 3 | 3 |

Three example weightings, each summing to 1.0:

| Scenario | Damage | Payload | Flex Tol. | Lateral | Air Eff. | Clean | Maturity | Small Parts |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A: 300 mm wafer, cleanroom | 0.25 | 0.15 | 0.05 | 0.10 | 0.05 | 0.25 | 0.10 | 0.05 |
| B: Ultra-thin flexible foil | 0.20 | 0.10 | 0.25 | 0.10 | 0.05 | 0.10 | 0.10 | 0.10 |
| C: Micro-component | 0.20 | 0.05 | 0.05 | 0.10 | 0.10 | 0.15 | 0.10 | 0.25 |

The matrix is a way to expose trade-offs, not an answer. Changing a weight changes the ranking, so test the sensitivity of the result to the weights before committing.

### Worked Example: Thin Glass Sheet

**Example**

A glass sheet of 300 × 200 × 0.5 mm is held horizontally by four 40 mm noncontact grippers with a safety factor of 3 and a vertical acceleration of 2 m/s². The script below applies the screening calculations and the decision matrix.

```python
import math

G = 9.80665

MATS = {
    "Si wafer 0.775 mm": dict(E=130e9, nu=0.28, rho=2330, t=0.775e-3),
    "Glass 0.5 mm":      dict(E=70e9,  nu=0.23, rho=2500, t=0.5e-3),
    "Glass 0.1 mm":      dict(E=70e9,  nu=0.23, rho=2500, t=0.1e-3),
    "Si 0.1 mm":         dict(E=130e9, nu=0.28, rho=2330, t=0.1e-3),
}

def plate_D(m):
    return m["E"] * m["t"]**3 / (12 * (1 - m["nu"]**2))

def clamped_plate_under_pressure(m, q, R):
    sigma = 3 * q * R**2 / (4 * m["t"]**2)
    w = q * R**4 / (64 * plate_D(m))
    return sigma, w

def strip_between_supports(m, L):
    """Cylindrical bending of a self-weight strip, simply supported, per unit width."""
    w = m["rho"] * G * m["t"]                    # N/m per m width
    Ep = m["E"] / (1 - m["nu"]**2)
    I = m["t"]**3 / 12
    S = m["t"]**2 / 6
    delta = 5 * w * L**4 / (384 * Ep * I)
    sigma = w * L**2 / (8 * S)
    return delta, sigma

print("Local pressure bending screen (clamped circular region, q=500 Pa, R=20 mm)")
for name, m in MATS.items():
    s, w = clamped_plate_under_pressure(m, 500.0, 0.020)
    print(f"  {name:18s} sigma={s/1e6:6.2f} MPa  deflection={w*1e6:8.1f} um")

print("\nSelf-weight sag between support rows (Glass 0.5 mm)")
for L in (0.10, 0.15, 0.20, 0.30):
    d, s = strip_between_supports(MATS["Glass 0.5 mm"], L)
    print(f"  span={L*1e3:4.0f} mm  sag={d*1e3:6.3f} mm  sigma={s/1e6:5.2f} MPa")

print("\nGlass sheet 300 x 200 x 0.5 mm, 4 grippers D=40 mm, SF=3, a_v=2 m/s^2")
m_sheet = 2500 * 0.5e-3 * 0.300 * 0.200
n, d_g, sf, a_v = 4, 0.040, 3.0, 2.0
f_each = sf * m_sheet * (G + a_v) / n
area = math.pi * (d_g / 2)**2
q = f_each / area
s, w = clamped_plate_under_pressure(MATS["Glass 0.5 mm"], q, d_g / 2)
print(f"  mass={m_sheet*1e3:.1f} g  weight={m_sheet*G:.3f} N")
print(f"  lift per gripper={f_each:.3f} N  mean pressure={q:.0f} Pa")
print(f"  local bending: sigma={s/1e6:.2f} MPa  deflection={w*1e6:.1f} um")

def choked_mass_flow(a, p0_abs, t0=293.15, cd=0.8):
    return cd * 0.0404 * a * p0_abs / math.sqrt(t0)

a_noz = 2 * math.pi * (0.5e-3)**2
md = choked_mass_flow(a_noz, 6.013e5)
q_nlmin = md / 1.204 * 6e4
print(f"  per gripper, 2 x 1.0 mm nozzles @ 5 bar(g): {q_nlmin:.1f} NL/min")
hours = 16 * 250
for duty in (1.0, 0.25):
    nm3 = q_nlmin / 1000 * 60 * hours * duty * n
    print(f"  duty {duty*100:3.0f}%: {nm3:8.0f} Nm3/yr  ~{nm3*0.1:7.0f} kWh/yr at 0.1 kWh/Nm3")

# weighted decision matrix (subjective, illustrative scores 1..5)
scores = {
    "Bernoulli/Coanda": [4, 4, 3, 2, 2, 4, 5, 2],
    "Vortex":           [4, 3, 4, 2, 2, 4, 4, 3],
    "Acoustic NFAL":    [5, 3, 2, 2, 5, 5, 2, 2],
    "Acoustic levit.":  [5, 1, 1, 2, 4, 4, 2, 5],
    "Electroadhesion":  [3, 3, 4, 5, 5, 3, 3, 3],
}
scen = {
    "A wafer, cleanroom": [.25, .15, .05, .10, .05, .25, .10, .05],
    "B ultra-thin foil":  [.20, .10, .25, .10, .05, .10, .10, .10],
    "C micro-component":  [.20, .05, .05, .10, .10, .15, .10, .25],
}
print("\nWeighted decision matrix (illustrative)")
for sname, w in scen.items():
    assert abs(sum(w) - 1) < 1e-9
    ranked = sorted(((sum(x*y for x, y in zip(w, sc)), t) for t, sc in scores.items()), reverse=True)
    print(f"  {sname}: " + "  ".join(f"{t}={v:.2f}" for v, t in ranked))
```

**Output**



```
Local pressure bending screen (clamped circular region, q=500 Pa, R=20 mm)
  Si wafer 0.775 mm  sigma=  0.25 MPa  deflection=     0.2 um
  Glass 0.5 mm       sigma=  0.60 MPa  deflection=     1.6 um
  Glass 0.1 mm       sigma= 15.00 MPa  deflection=   203.0 um
  Si 0.1 mm          sigma= 15.00 MPa  deflection=   106.3 um

Self-weight sag between support rows (Glass 0.5 mm)
  span= 100 mm  sag= 0.021 mm  sigma= 0.37 MPa
  span= 150 mm  sag= 0.105 mm  sigma= 0.83 MPa
  span= 200 mm  sag= 0.332 mm  sigma= 1.47 MPa
  span= 300 mm  sag= 1.679 mm  sigma= 3.31 MPa

Glass sheet 300 x 200 x 0.5 mm, 4 grippers D=40 mm, SF=3, a_v=2 m/s^2
  mass=75.0 g  weight=0.735 N
  lift per gripper=0.664 N  mean pressure=528 Pa
  local bending: sigma=0.63 MPa  deflection=1.7 um
  per gripper, 2 x 1.0 mm nozzles @ 5 bar(g): 88.9 NL/min
  duty 100%:    85297 Nm3/yr  ~   8530 kWh/yr at 0.1 kWh/Nm3
  duty  25%:    21324 Nm3/yr  ~   2132 kWh/yr at 0.1 kWh/Nm3

Weighted decision matrix (illustrative)
  A wafer, cleanroom: Acoustic NFAL=3.80  Bernoulli/Coanda=3.65  Vortex=3.50  Electroadhesion=3.35  Acoustic levit.=3.30
  B ultra-thin foil: Electroadhesion=3.55  Vortex=3.50  Bernoulli/Coanda=3.35  Acoustic NFAL=3.15  Acoustic levit.=2.85
  C micro-component: Acoustic levit.=3.75  Electroadhesion=3.45  Acoustic NFAL=3.40  Vortex=3.30  Bernoulli/Coanda=3.15
```

Interpretation:

- **Thickness dominates.** At the same pressure, the 0.1 mm parts see 15 MPa and hundreds of micrometers of deflection, while the 0.5 mm glass sees 0.6 MPa and under 2 µm. A gap of roughly 100 µm cannot accommodate 200 µm of deflection, so ultra-thin parts either touch the gripper or flutter. Stress depends on thickness only (for a given $q$ and $R$), which is why glass and silicon of equal thickness show equal stress.
- **Span matters more than lift.** Sag rises from 0.021 mm at a 100 mm span to 1.68 mm at 300 mm. The grippers must be placed to limit the span, not just to carry the weight.
- **Lift is not the limiting factor for the glass sheet.** Each gripper needs only about 0.66 N, a mean pressure of 528 Pa, and the local bending stress is small. The design problem is gap, flutter, and lateral restraint.
- **Air cost is large unless gated.** Four grippers at 88.9 NL/min each use about 8,530 kWh of compressor energy per year at continuous operation under the stated assumptions, and about 2,130 kWh if the air is on only 25% of the time. [Inference] The 0.1 kWh per normal cubic meter figure is a typical estimate, and actual compressor efficiency varies.
- **The matrix ranking depends on the scenario.** For the wafer weighting, acoustic NFAL scores highest, with Bernoulli/Coanda close behind. For the foil weighting, electroadhesion and vortex lead. For micro-components, acoustic levitation leads. The close scores show that weights and real supplier data should decide the final choice.

All numbers are screening estimates from idealized models. The decision matrix uses subjective scores. Confirm any selection with measurements on the real part, gripper, and air supply.

### Lateral Restraint and Part Location

Noncontact grippers provide little sideways holding force. Reliable handling adds mechanical constraint:

- **Edge pins or posts** at the part perimeter, made of a soft, low-particle material and positioned within the allowed edge exclusion zone.
- **Edge rings or rails** that limit drift while leaving clearance in normal operation.
- **Acceleration limits** in the motion profile, so inertial force does not push the part into the guides hard enough to chip the edge.
- **Controlled approach and release**, with the gripper lowered or raised at limited speed so the airflow settles before motion.
- **Alignment features** at the placement station, for example a lead-in chamfer that guides the part as the gripper releases it.

For vertical or inverted handling the gripper must carry the full weight and the pins carry the lateral load. Use a larger safety factor and test the failure case explicitly.

### Process Integration

- **Air quality.** Use filtered, dry, oil-free compressed air with point-of-use filtration. Specify the purity class per ISO 8573-1 appropriate to the process, and consider cleanroom-compatible materials and exhaust routing.
- **Pressure regulation and valving.** A precision regulator stabilizes lift because lift depends on supply pressure. A fast valve close to the gripper limits dead volume and gives a quick release.
- **Electrostatic control.** Dry airflow can charge insulating parts. Use ionizers and grounded components where charge is a risk.
- **Thermal considerations.** For hot parts, select heat-resistant gripper materials and account for thermal expansion of the gap. Avoid cold jets that thermally shock a hot part.
- **Sensing.** Back-pressure or flow sensors, proximity sensors, or optical sensors confirm part presence and detect gap changes.
- **Noise.** Check workplace limits and add mufflers where needed. Acoustic systems also need shielding from high-intensity ultrasound.
- **Loss of supply.** Provide supply monitoring, a reservoir sized for a safe put-down, and catch features, because none of these grippers holds without continuous air or drive.

```mermaid
flowchart TD
    A["Define part: mass, thickness, stiffness, flatness, surface limits"] --> B{"Part rigid and flat, thickness greater than about 0.3 mm?"}
    B -- "Yes" --> C{"Cleanroom or very low particle limit?"}
    B -- "No: thin, flexible, or warped" --> D{"Deflection under gripper pressure small versus gap?"}
    C -- "Yes" --> E["Acoustic NFAL or filtered Bernoulli/Coanda"]
    C -- "No" --> F["Bernoulli/Coanda"]
    D -- "Yes" --> G["Vortex gripper, multiple heads"]
    D -- "No" --> H["Consider low-contact option or edge handling"]
    A --> I{"Part smaller than a few mm and very light?"}
    I -- "Yes" --> J["Acoustic levitation or array"]
    E --> K["Add lateral restraint, sensing, supply-loss protection"]
    F --> K
    G --> K
    H --> K
    J --> K
    K --> L["Validate on real parts under real motion profile"]
```

The thickness threshold in the flowchart is only a rough starting point [Inference]. The real boundary depends on material stiffness, pressure level, and gap, so use the screening calculations for the specific part.

### Validation Test Plan

1. **Static hold test.** Measure lift versus supply pressure and gap on the real part, with a load cell or calibrated weights.
2. **Flutter and gap test.** Observe the part under the gripper with a gap sensor or high-speed camera to detect oscillation or touchdown.
3. **Motion profile test.** Run the actual accelerations and speeds, and record drift and any edge contact.
4. **Loss-of-supply test.** Cut air or power and confirm the part lands safely on the catch features.
5. **Damage inspection.** Check for scratches, edge chips, and microcracks, with optical inspection or a suitable sensitivity method for the material.
6. **Particle and contamination test.** Count particles or residue in the cleanroom class required.
7. **Thermal and ESD checks.** Measure part temperature change and surface charge where relevant.
8. **Repeatability.** Run a large number of cycles and track failures, drift, and wear.
9. **Part variation.** Test the extremes of part warp, thickness, and surface condition expected in production.

### Risk Summary

| Risk | Likely Cause | Mitigation |
| --- | --- | --- |
| Part touches gripper | Deflection comparable to gap, supply droop | Smaller pressure, more heads, stiffer support, gap sensing |
| Edge chipping at guides | Acceleration into pins, hard pin material | Soft pins, acceleration limit, lead-in features |
| Excess sag or bending | Support span too large | Reduce span, add grippers |
| Particle contamination | Unfiltered air, wear | Point-of-use filtration, wear-resistant materials |
| Drop on supply loss | No passive hold | Supply monitoring, reservoir, catch surface |
| Electrostatic attraction | Dry air on insulator | Ionizer, grounded hardware |
| High air cost | Continuous flow | Gate airflow, efficient nozzles, fewer or smaller heads |

### Selection Checklist

1. Record part mass, size, thickness, material, flatness, porosity, and surface limits.
2. Define orientation, accelerations, cycle time, and placement accuracy.
3. Compute required lift per gripper with safety factor and dynamic loads.
4. Screen local pressure bending and self-weight sag, and compare deflection to the working gap.
5. Shortlist technologies from the landscape table and score them with project weights.
6. Check air supply, energy cost, noise, and cleanroom compatibility.
7. Design lateral restraint, edge contact materials, and release strategy.
8. Add sensing and loss-of-supply protection.
9. Run the validation test plan on real parts and the real motion profile.
10. Revisit the decision matrix with measured data before final selection.

### Common Pitfalls

- Selecting on lift capacity alone and ignoring deflection relative to the gap.
- Treating "noncontact" as damage-free without checking edge guides and release.
- Placing grippers too far apart on a flexible sheet, so sag and stress dominate.
- Trusting the decision-matrix ranking without checking sensitivity to the weights.
- Underestimating air consumption and compressor cost.
- Skipping the loss-of-supply case.
- Using subjective scores in the decision matrix as if they were measured values.

**Conclusion**

Selecting a noncontact gripper for thin and fragile parts means matching the part's stiffness, size, and surface limits to the gripper's lift, stand-off, lateral restraint, and cleanliness profile. Screening calculations show that thin parts are sensitive to local pressure (stress scales as $1/t^2$, deflection as $1/t^3$) and to support span (sag as $L^4$), so these checks often decide the choice before lift capacity does. A weighted decision matrix then makes trade-offs explicit, but its scores and weights must come from supplier data and project priorities. Robust selections add edge-gentle lateral restraint, sensing, and supply-loss protection, and are confirmed by measurement on the real part under the real motion profile.

**Related Topics**

- Vortex and Coanda effect grippers (airflow-based noncontact holding)
- Acoustic levitation grippers (near-field, standing-wave, and phased-array)
- Electroadhesion and electrostatic grippers
- Wafer-handling end-effectors and edge-grip designs
- Plate and shell mechanics for thin-part handling
- Compressed-air quality, filtration, and energy management
- ESD control and ionization in automated handling
- Gripper validation, test methods, and risk assessment
- Motion-profile design for fragile payloads