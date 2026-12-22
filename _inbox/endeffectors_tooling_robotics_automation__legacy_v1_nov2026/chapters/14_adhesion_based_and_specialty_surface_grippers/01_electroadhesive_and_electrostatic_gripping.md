## Electroadhesive and Electrostatic Gripping

### Overview

**Electroadhesion** (EA) holds an object by electrostatic attraction. A high voltage applied to electrodes covered by a thin dielectric layer creates an electric field. The field induces charge, or polarization, in the workpiece, and the Maxwell stress between pad and workpiece produces an attractive pressure. **Electrostatic gripping** is the broader term. It also covers **electrostatic chucks** (ESCs), which clamp semiconductor wafers and flat glass panels.

The gripper has no moving parts, draws very little power once charged, needs no air supply, and works in vacuum. It can handle conductive, semiconducting, and insulating objects, including fabrics, films, paper, and wafers. The costs are high-voltage electronics, sensitivity to surface roughness and humidity, residual charge that can delay release, and a force that depends strongly on contact quality.

**Key Points**

- Attraction pressure scales with the square of the electric field. In the idealized parallel-plate case it varies as $V^2$ and as $1/d^2$ with dielectric thickness $d$.
- Real force depends on contact: any air gap between dielectric and workpiece cuts the force and can cause partial discharge.
- Three mechanisms exist: Coulombic attraction (insulating dielectric), the Johnsen–Rahbek effect (slightly conductive dielectric), and fringing-field attraction of insulating objects by interdigitated electrodes.
- Power is very low, but charge dynamics control release time, so active discharge or polarity reversal is normally part of the design.
- Dielectric breakdown, partial discharge, electrostatic discharge (ESD) to the workpiece, and operator shock are the main safety concerns.

### Operating Principles

**Coulombic attraction.** The electrode is covered by an insulating dielectric. The charge on the electrode is balanced by induced opposite charge on the workpiece surface, and the pair acts like a charged capacitor with attractive pressure across it. Charge does not move through the dielectric.

**Johnsen–Rahbek (JR) effect.** If the dielectric has a modest bulk conductivity (typical of semiconducting ceramics and some polymers), charge slowly migrates through it and accumulates at the dielectric surface. Most of the applied voltage then appears across the microscopic air gap between that surface and the workpiece, which raises the local field and the force at a given voltage. [Inference] Reported forces at a given voltage are much higher than for a purely Coulombic design, limited by gap breakdown and contact quality.

**Fringing-field attraction of insulating objects.** With a pad that has interdigitated electrodes (IDEs) of alternating polarity, the fringing field penetrates an insulating workpiece such as paper, fabric, or plastic film and polarizes it. The polarized object is drawn toward the region of strongest field. [Inference] Field penetration depth is of the order of the electrode period, so electrode pitch affects how strongly the field couples into a thin or thick object.

**Monopolar and bipolar designs.**

- A **monopolar** pad has one electrode, and the workpiece acts as the counter electrode, so it must be grounded or otherwise connected (in wafer chucks, often through a plasma).
- A **bipolar** pad has two electrodes of opposite polarity on the pad, and the workpiece can float. For a floating conductive workpiece the two electrode areas act as two capacitors in series, so each sees about half of the electrode-to-electrode voltage. The pressure on the electrode area is therefore about one quarter of the monopolar value for the same voltage difference.

| Type | Mechanism | Workpiece | Notes |
| --- | --- | --- | --- |
| Coulombic bipolar | Induced charge across insulating dielectric | Conductive or semiconducting (floating) | Fast, controllable release; no workpiece connection |
| Coulombic monopolar | Workpiece acts as counter electrode | Conductive, grounded | Needs a ground path |
| Johnsen–Rahbek | Charge migration across leaky dielectric | Conductive or semiconducting | Higher force per volt; slow charge and slow release |
| Interdigitated fringing field | Fringing field polarizes the object | Insulating films, fabric, paper | Force depends on pitch and object permittivity |

### Pad Construction

(svg_diagram) The figure below shows the cross-section of a bipolar interdigitated electroadhesive pad holding a workpiece. The air gap is exaggerated.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-label="Bipolar interdigitated electroadhesive pad (svg_diagram)">

<title>Bipolar Interdigitated Electroadhesive Pad (svg_diagram)</title>

<rect x="0" y="0" width="640" height="340" fill="`#ffffff`" />

<text x="320" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="`#222222`">Bipolar Interdigitated Electroadhesive Pad (svg_diagram)</text>



<rect x="150" y="70" width="360" height="40" fill="`#f3e7b8`" stroke="`#333333`" stroke-width="1.5" />



<rect x="150" y="50" width="360" height="20" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="1.5" />



<rect x="165" y="70" width="30" height="10" fill="`#c0392b`" stroke="`#333333`" stroke-width="1" />

<rect x="225" y="70" width="30" height="10" fill="`#2a5db0`" stroke="`#333333`" stroke-width="1" />

<rect x="285" y="70" width="30" height="10" fill="`#c0392b`" stroke="`#333333`" stroke-width="1" />

<rect x="345" y="70" width="30" height="10" fill="`#2a5db0`" stroke="`#333333`" stroke-width="1" />

<rect x="405" y="70" width="30" height="10" fill="`#c0392b`" stroke="`#333333`" stroke-width="1" />

<rect x="465" y="70" width="30" height="10" fill="`#2a5db0`" stroke="`#333333`" stroke-width="1" />



<rect x="150" y="118" width="360" height="42" fill="`#c9d1d9`" stroke="`#333333`" stroke-width="1.5" />



<path d="M180,82 C180,138 240,138 240,82" fill="none" stroke="`#777777`" stroke-width="1.5" stroke-dasharray="4 3" />

<path d="M240,82 C240,138 300,138 300,82" fill="none" stroke="`#777777`" stroke-width="1.5" stroke-dasharray="4 3" />

<path d="M300,82 C300,138 360,138 360,82" fill="none" stroke="`#777777`" stroke-width="1.5" stroke-dasharray="4 3" />

<path d="M360,82 C360,138 420,138 420,82" fill="none" stroke="`#777777`" stroke-width="1.5" stroke-dasharray="4 3" />

<path d="M420,82 C420,138 480,138 480,82" fill="none" stroke="`#777777`" stroke-width="1.5" stroke-dasharray="4 3" />



<text x="180" y="138" font-family="sans-serif" font-size="14" text-anchor="middle" fill="`#222222`">−</text>

<text x="240" y="138" font-family="sans-serif" font-size="14" text-anchor="middle" fill="`#222222`">+</text>

<text x="300" y="138" font-family="sans-serif" font-size="14" text-anchor="middle" fill="`#222222`">−</text>

<text x="360" y="138" font-family="sans-serif" font-size="14" text-anchor="middle" fill="`#222222`">+</text>

<text x="420" y="138" font-family="sans-serif" font-size="14" text-anchor="middle" fill="`#222222`">−</text>

<text x="480" y="138" font-family="sans-serif" font-size="14" text-anchor="middle" fill="`#222222`">+</text>



<text x="520" y="64" font-family="sans-serif" font-size="11" fill="`#222222`">Backing</text>

<text x="520" y="78" font-family="sans-serif" font-size="11" fill="`#222222`">Electrodes (+ / −)</text>

<text x="520" y="98" font-family="sans-serif" font-size="11" fill="`#222222`">Dielectric (d)</text>

<text x="520" y="115" font-family="sans-serif" font-size="11" fill="`#222222`">Air gap g</text>

<text x="520" y="144" font-family="sans-serif" font-size="11" fill="`#222222`">Workpiece</text>

<text x="330" y="182" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#555555`">Dashed = fringing field; ± under workpiece surface = induced charge</text>



<line x1="110" y1="152" x2="110" y2="112" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrEa1)" />

<text x="110" y="104" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#1e6b3a`">adhesion F_n</text>

<line x1="330" y1="198" x2="330" y2="240" stroke="`#c0392b`" stroke-width="3" marker-end="url(#arrEa2)" />

<text x="330" y="258" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#c0392b`">weight m·g</text>

<text x="330" y="310" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Red electrode = positive, blue electrode = negative</text>

</svg>

**Materials and layout.**

- **Dielectric layers.** Polyimide, PET, silicone elastomers such as PDMS, PVDF-based films, and parylene coatings are common, as are ceramic layers on chucks. Thickness is typically tens of micrometers [Inference]. Higher permittivity raises force, but high-permittivity composites often have lower breakdown strength.
- **Electrodes.** Copper, printed conductive ink, or thin metal films. Electrode edges are rounded or encapsulated to limit field concentration.
- **Patterns.** Interdigitated combs, concentric rings, spirals, and checkerboards. Smaller pitch concentrates the field near the surface, and larger pitch couples deeper into thick objects.
- **Compliance.** A soft dielectric or compliant backing lets the pad conform to rough or curved surfaces, which reduces the effective air gap.

### Force Models

For a conductive workpiece in contact through a dielectric of thickness $d$ and relative permittivity $\varepsilon_r$, with a residual air gap $g$, the electric field in the air gap is $E_{air} = V/(g + d/\varepsilon_r)$, and the attraction pressure is:

$$P = \frac{1}{2}\,\varepsilon_0\,E_{air}^2 = \frac{\varepsilon_0 V^2}{2\left(g + d/\varepsilon_r\right)^2}$$

The field inside the dielectric, which sets the breakdown margin, is:

$$E_d = \frac{V}{d + \varepsilon_r\, g}$$

The force on an area $A$ in perfect contact is $F = P\,A$. For a **bipolar** pad with a floating conductive workpiece, use roughly $V/2$ per electrode in these formulas. [Inference] For IDE pads on insulating workpieces, no simple closed form applies, and force is usually found by electrostatic simulation or measurement. Measured force typically increases roughly with $V^2$.

**Johnsen–Rahbek limit.** If charge migration places most of the voltage across a micro gap of width $g_\mu$, the pressure approaches:

$$P_{JR} \approx \frac{1}{2}\,\varepsilon_0\left(\frac{V}{g_\mu}\right)^2$$

[Inference] In practice this is limited by the gap's breakdown field, by contact quality, and by how much charge has actually migrated.

**Air-gap breakdown (Paschen law).** Breakdown voltage across a uniform gap in a gas depends on the product of pressure and gap, $pd$:

$$V_b = \frac{B\,(pd)}{\ln(A\,pd) - \ln\!\left[\ln\!\left(1 + 1/\gamma\right)\right]}$$

For air, typical constants are $A = 15$ (cm·Torr)⁻¹, $B = 365$ V/(cm·Torr), and secondary-emission coefficient $\gamma \approx 0.01$. Air has a minimum breakdown voltage of roughly 327 V near a gap of several micrometers at atmospheric pressure. For very small gaps this simple formula diverges, so it predicts no breakdown there. [Inference] It is a uniform-field approximation, and real micro-gap behavior can differ.

**Shear holding.** A pad resists sideways loads by friction:

$$F_{shear} \approx \mu\,F_n$$

where $F_n$ is the electroadhesion normal force and $\mu$ is the friction coefficient between pad and workpiece. [Inference] Friction coefficients vary widely with surface and dielectric material, so measure shear capacity directly.

### Screening Results

Using the models above for a polyimide film ($d = 50\ \mu$m, $\varepsilon_r = 3.4$) on a 100 cm² pad, with a conductive workpiece:

| Voltage (V) | Pressure, Perfect Contact (kPa) | Force (N) | Pressure, 5 µm Gap (kPa) | Force (N) |
| --- | --- | --- | --- | --- |
| 250 | 1.28 | 12.8 | 0.71 | 7.1 |
| 500 | 5.12 | 51.2 | 2.85 | 28.5 |
| 1000 | 20.47 | 204.7 | 11.40 | 114.0 |
| 1500 | 46.06 | 460.6 | 25.65 | 256.5 |
| 2000 | 81.88 | 818.8 | 45.60 | 456.0 |

The dielectric thickness dependence at 1000 V with no gap:

| Thickness (µm) | Pressure (kPa) | Field in Dielectric (MV/m) |
| --- | --- | --- |
| 12.5 | 327.53 | 80.0 |
| 25.0 | 81.88 | 40.0 |
| 50.0 | 20.47 | 20.0 |
| 100.0 | 5.12 | 10.0 |

Halving the thickness quadruples pressure and doubles the dielectric field, so thin dielectrics need a reliable breakdown margin.

The air-gap dependence at 1000 V, with a Paschen check on the voltage across the gap:

| Gap (µm) | Pressure (kPa) | Voltage Across Gap (V) | Paschen Breakdown (V) | Result |
| --- | --- | --- | --- | --- |
| 0 | 20.47 | 0 | n/a | ok |
| 2 | 15.86 | 120 | no breakdown predicted (formula diverges) | ok |
| 5 | 11.40 | 254 | 657 | ok |
| 10 | 7.25 | 405 | 307 | breakdown risk |
| 20 | 3.68 | 576 | 347 | breakdown risk |
| 50 | 1.06 | 773 | 552 | breakdown risk |

Gaps of a few micrometers cut force by roughly half, and larger gaps both lose force and enter the partial-discharge regime. Roughness and contamination therefore matter more than raw voltage.

### Electrical Behavior and Charge Dynamics

**Capacitance and stored energy.** The pad is a capacitor:

$$C = \frac{\varepsilon_0\,\varepsilon_r\,A}{d}, \qquad E = \tfrac{1}{2} C V^2$$

For the 100 cm² example, $C \approx 6.0$ nF, and the energy per charge cycle at 1000 V is about 3.0 mJ. Switching energy is small.

**Leakage.** Current through the dielectric depends on its resistivity $\rho$, with resistance $R = \rho d/A$:

| Resistivity (Ω·m) | Resistance (Ω) | Leakage Current at 1000 V | Power | Relaxation Time $\varepsilon_0\varepsilon_r\rho$ |
| --- | --- | --- | --- | --- |
| $10^{9}$ | $5.0\times10^{6}$ | 200 µA | 200 mW | 0.030 s |
| $10^{12}$ | $5.0\times10^{9}$ | 0.2 µA | 0.2 mW | 30 s |
| $10^{14}$ | $5.0\times10^{11}$ | 0.002 µA | 0.002 mW | about 3000 s |
| $10^{16}$ | $5.0\times10^{13}$ | negligible | negligible | about 300,000 s |

The **dielectric relaxation time** $\tau = \varepsilon_0\varepsilon_r\rho$ sets how fast charge redistributes or decays. Leaky (JR-type) dielectrics respond in milliseconds to seconds. Good insulators hold charge for very long times, so release depends on active discharge rather than natural decay. Surface conduction from humidity can shorten decay in practice.

**Residual charge and release.** After the voltage is removed, residual charge can leave a lingering attraction. Remedies include shorting the electrodes through a bleed path, applying a short reverse-polarity pulse, using alternating polarity during holding to prevent charge accumulation, and choosing dielectrics with controlled surface conductivity. Release time should be verified for each workpiece, because it depends on workpiece material, humidity, and hold duration.

### Holding Force Dependencies

```mermaid
flowchart LR
    V["Applied voltage V"] --> E["Electric field in gap and dielectric"]
    D["Dielectric thickness d, permittivity er"] --> E
    G["Residual air gap g: roughness, dust, curvature"] --> E
    E --> P["Attraction pressure P = 0.5 e0 E^2"]
    A["Contact area A"] --> F["Normal force F = P x A"]
    P --> F
    W["Workpiece: conductive, semiconducting, insulating"] --> P
    H["Humidity, temperature, charge migration"] --> P
    F --> S["Shear capacity = mu x F"]
    B["Breakdown limits: dielectric strength, Paschen"] -. limits .-> V
```

**Voltage.** Pressure scales roughly with $V^2$ until limited by dielectric breakdown or partial discharge.

**Dielectric thickness and permittivity.** Pressure rises as thickness falls and permittivity rises, up to the breakdown limit.

**Air gap and roughness.** The single largest practical loss. Gaps of micrometers cut force substantially, and larger gaps cause partial discharge.

**Contact area and conformity.** Compliant pads, soft dielectrics, and mechanical preload increase real contact area on rough, curved, or wrinkled surfaces.

**Electrode geometry.** Pitch, width, and pattern set the field distribution. For IDE pads on insulating objects, pitch controls how deeply the field couples into the object.

**Workpiece properties.** Conductivity, permittivity, thickness, and surface coatings set the induced charge and the field. Thin or low-permittivity insulating objects couple more weakly.

**Humidity and temperature.** Both change surface and bulk conductivity, and so charge migration and release. Temperature dependence is strong for JR-type dielectrics. [Inference] Humidity often changes both holding force and release time, so test across the expected range.

**Time under voltage.** JR designs build force over time as charge migrates. Coulombic designs reach full force quickly.

**Contamination and wear.** Dust, oils, and dielectric wear or aging raise the effective gap and lower breakdown strength.

**Load direction.** Normal and shear capacities differ, with shear set by friction.

### Drive Electronics and Control

- **High-voltage supply.** A current-limited DC-DC converter producing the required voltage, often in the kilovolt range [Inference]. Current limits are set to protect both the pad and users.
- **Polarity control.** An H-bridge or switching stage can reverse polarity for release, or alternate polarity at low frequency during a long hold to limit charge buildup.
- **Discharge circuit.** A controlled bleed resistor or switched short quickly discharges the pad and speeds release.
- **Ramp control.** Controlled voltage ramps limit inrush and avoid breakdown during charging.
- **Presence and contact sensing.** Pad capacitance changes as a workpiece approaches and contacts the surface, so capacitance measurement can detect part presence and contact quality. Leakage-current monitoring can detect unusual conduction or incipient breakdown.
- **Monitoring.** Voltage and current monitoring, with interlocks that remove voltage on a fault.
- **Electrical safety.** Design the isolation, enclosure, and current limiting to the applicable electrical safety standards for the installation.

### Applications

- **Semiconductor wafer handling.** Electrostatic chucks hold wafers during processing, in vacuum, under thermal load, and with backside gas cooling. Both Coulombic and JR chucks are used.
- **Flat-panel and glass handling.** Large flat glass panels are clamped electrostatically where vacuum is unavailable.
- **Fabric, paper, and film pick-and-place.** IDE pads lift lightweight, flexible, and insulating sheets that vacuum cups handle poorly because of porosity.
- **Soft robotics.** Thin electroadhesive films act as grippers or as controllable clutches in soft actuators and wearables.
- **Climbing and perching robots.** Pads let robots adhere to walls and ceilings of varied materials.
- **Space and vacuum applications.** Because the attraction does not depend on air, it can grasp objects in vacuum, subject to the low-pressure breakdown behavior of the surrounding gas.

### Worked Example

**Example**

The script below computes force versus voltage, thickness, and gap for a polyimide pad, checks gap breakdown with the Paschen law, and estimates the electrical quantities.

```python
import math

EPS0 = 8.854e-12
G = 9.80665

def ea_pressure(v, d, eps_r, gap=0.0):
    """Coulombic attraction pressure (Pa) for a conductive part through dielectric d and air gap."""
    e_air = v / (gap + d / eps_r)
    return 0.5 * EPS0 * e_air**2

def dielectric_field(v, d, eps_r, gap=0.0):
    return v / (d + eps_r * gap)

def paschen_breakdown(gap, p_torr=760.0, A=15.0, B=365.0, gamma=0.01):
    pd = p_torr * gap * 100.0          # gap in m -> cm
    denom = math.log(A * pd) - math.log(math.log(1 + 1 / gamma))
    return float("inf") if denom <= 0 else B * pd / denom

D, ER, AREA = 50e-6, 3.4, 0.010          # polyimide film, 100 cm^2 pad

print("Voltage sweep (d=50 um, er=3.4, perfect contact vs 5 um air gap, pad 100 cm^2)")
for v in (250, 500, 1000, 1500, 2000):
    p0 = ea_pressure(v, D, ER, 0.0)
    p5 = ea_pressure(v, D, ER, 5e-6)
    print(f"  V={v:4d}  P(0 um)={p0/1e3:6.2f} kPa F={p0*AREA:6.1f} N | P(5 um)={p5/1e3:6.2f} kPa F={p5*AREA:6.1f} N")

print("\nDielectric thickness sweep (V=1000, no gap)")
for d_um in (12.5, 25, 50, 100):
    p = ea_pressure(1000, d_um * 1e-6, ER, 0.0)
    e_d = dielectric_field(1000, d_um * 1e-6, ER, 0.0)
    print(f"  d={d_um:5.1f} um  P={p/1e3:7.2f} kPa  field in dielectric={e_d/1e6:5.1f} MV/m")

print("\nAir-gap sweep (V=1000, d=50 um) with Paschen check")
for g_um in (0, 2, 5, 10, 20, 50):
    g = g_um * 1e-6
    p = ea_pressure(1000, D, ER, g)
    e_air = 1000 / (g + D / ER)
    v_gap = e_air * g
    vb = paschen_breakdown(g) if g > 0 else float("inf")
    flag = "BREAKDOWN RISK" if v_gap > vb else "ok"
    vb_txt = "   n/a" if g == 0 else f"{vb:6.0f}"
    print(f"  g={g_um:3d} um  P={p/1e3:6.2f} kPa  V_gap={v_gap:6.0f} V  Paschen={vb_txt} V  {flag}")

print("\nElectrical: capacitance, stored energy, leakage, relaxation (V=1000, 100 cm^2, d=50 um)")
c = EPS0 * ER * AREA / D
print(f"  C = {c*1e9:.2f} nF   energy = {0.5*c*1000**2*1e3:.2f} mJ per charge cycle")
for rho in (1e9, 1e12, 1e14, 1e16):
    r = rho * D / AREA
    i = 1000 / r
    tau = EPS0 * ER * rho
    print(f"  rho={rho:7.0e} ohm*m  R={r:9.2e} ohm  I={i*1e6:11.4f} uA  P={i*1000*1e3:9.4f} mW  tau_relax={tau:9.3g} s")
```

**Output**



```
Voltage sweep (d=50 um, er=3.4, perfect contact vs 5 um air gap, pad 100 cm^2)
  V= 250  P(0 um)=  1.28 kPa F=  12.8 N | P(5 um)=  0.71 kPa F=   7.1 N
  V= 500  P(0 um)=  5.12 kPa F=  51.2 N | P(5 um)=  2.85 kPa F=  28.5 N
  V=1000  P(0 um)= 20.47 kPa F= 204.7 N | P(5 um)= 11.40 kPa F= 114.0 N
  V=1500  P(0 um)= 46.06 kPa F= 460.6 N | P(5 um)= 25.65 kPa F= 256.5 N
  V=2000  P(0 um)= 81.88 kPa F= 818.8 N | P(5 um)= 45.60 kPa F= 456.0 N

Dielectric thickness sweep (V=1000, no gap)
  d= 12.5 um  P= 327.53 kPa  field in dielectric= 80.0 MV/m
  d= 25.0 um  P=  81.88 kPa  field in dielectric= 40.0 MV/m
  d= 50.0 um  P=  20.47 kPa  field in dielectric= 20.0 MV/m
  d=100.0 um  P=   5.12 kPa  field in dielectric= 10.0 MV/m

Air-gap sweep (V=1000, d=50 um) with Paschen check
  g=  0 um  P= 20.47 kPa  V_gap=     0 V  Paschen=   n/a V  ok
  g=  2 um  P= 15.86 kPa  V_gap=   120 V  Paschen=   inf V  ok
  g=  5 um  P= 11.40 kPa  V_gap=   254 V  Paschen=   657 V  ok
  g= 10 um  P=  7.25 kPa  V_gap=   405 V  Paschen=   307 V  BREAKDOWN RISK
  g= 20 um  P=  3.68 kPa  V_gap=   576 V  Paschen=   347 V  BREAKDOWN RISK
  g= 50 um  P=  1.06 kPa  V_gap=   773 V  Paschen=   552 V  BREAKDOWN RISK

Electrical: capacitance, stored energy, leakage, relaxation (V=1000, 100 cm^2, d=50 um)
  C = 6.02 nF   energy = 3.01 mJ per charge cycle
  rho=  1e+09 ohm*m  R= 5.00e+06 ohm  I=   200.0000 uA  P= 200.0000 mW  tau_relax=   0.0301 s
  rho=  1e+12 ohm*m  R= 5.00e+09 ohm  I=     0.2000 uA  P=   0.2000 mW  tau_relax=     30.1 s
  rho=  1e+14 ohm*m  R= 5.00e+11 ohm  I=     0.0020 uA  P=   0.0020 mW  tau_relax= 3.01e+03 s
  rho=  1e+16 ohm*m  R= 5.00e+13 ohm  I=     0.0000 uA  P=   0.0000 mW  tau_relax=   3.01e+05 s
```

Interpretation:

- **Force scales as $V^2$.** Doubling voltage from 500 V to 1000 V quadruples pressure (5.12 to 20.47 kPa) in perfect contact.
- **Thin dielectrics are powerful but stressed.** Cutting thickness from 50 µm to 25 µm quadruples pressure and doubles the dielectric field from 20 to 40 MV/m. Whether that field is acceptable depends on the dielectric's breakdown strength and aging, and a safety margin is needed [Inference].
- **A micro air gap costs force and risks discharge.** A 5 µm gap halves the force and is still below the Paschen estimate, but 10 µm and above is flagged for breakdown risk at 1000 V. Surface roughness and dust matter more than the exact voltage.
- **Ideal figures are upper bounds.** The 204.7 N figure assumes perfect contact over the whole 100 cm² pad. [Inference] Real pads on rough or wrinkled workpieces achieve a fraction of this, so measure force on actual parts.
- **Energy is small, leakage depends on the dielectric.** About 3 mJ is stored per charge cycle. Leakage power ranges from negligible to hundreds of milliwatts depending on resistivity, and the relaxation time spans milliseconds to days, which governs how quickly residual charge disappears.

These are idealized screening estimates. The models ignore edge effects, non-uniform fields, surface conduction, and the details of charge migration, so confirm force, release time, and breakdown margin by test.

### Safety and Failure Modes

- **Dielectric breakdown and partial discharge.** High fields and micro-gap discharge degrade the dielectric and can cause failure. Keep a margin to the dielectric strength and avoid large gaps at high voltage.
- **Electrostatic discharge to the workpiece.** Charged parts or sudden discharge can damage electronics and wafers. Ground and discharge in a controlled sequence.
- **Residual charge and delayed release.** Parts may stick or pop off unpredictably. Use active discharge and test release time.
- **Operator shock.** High voltage requires insulation, enclosures, interlocks, and current limiting.
- **Contamination.** Charged surfaces attract dust, which raises the effective gap.
- **Humidity and temperature effects.** Force and release time drift with environment.
- **Aging and wear.** Dielectric thinning, scratching, and contamination reduce breakdown strength and force over time.
- **Power loss.** Holding force decays as charge leaks away, at a rate set by the dielectric resistivity. For good insulators this can be slow, but it should not be relied on as a safe hold.
- **Safety factors.** [Inference] Apply a generous safety factor to both normal and shear loads, and validate with real parts, surfaces, and environmental conditions.

### Design Workflow

1. Define the workpiece material, thickness, size, surface roughness, and mass.
2. Choose the configuration: Coulombic bipolar, monopolar, JR, or interdigitated.
3. Size the pad area for the required force using the ideal pressure model, then apply a large derating for real contact.
4. Select the dielectric material and thickness, and the operating voltage, with a margin to breakdown.
5. Check partial-discharge risk for the expected air-gap range using a Paschen-type estimate.
6. Choose electrode pattern and pitch, using simulation for insulating workpieces.
7. Design the drive electronics, discharge and polarity-reversal strategy, and sensing.
8. Add safety isolation, interlocks, and current limits.
9. Test force, shear capacity, and release time on real parts across humidity and temperature.
10. Repeat the test after cycling and wear to confirm long-term behavior.

### Selection Checklist

1. Is the workpiece conductive, semiconducting, or insulating, and is it grounded or floating?
2. What are its surface roughness, flatness, and cleanliness?
3. What normal and shear loads, and what acceleration profile, must be supported?
4. Is vacuum, cleanroom, or a humid environment involved?
5. Is the electrical environment safe for high voltage and tolerant of ESD?
6. What release time and positioning accuracy are required?
7. Is the dielectric rated for the field with margin and for the expected life?
8. Is there a plan for residual charge and for power loss?

### Common Pitfalls

- Using the ideal parallel-plate force as if it were the real force.
- Ignoring roughness and air gaps, which reduce force and cause discharge.
- Pushing voltage or thinning the dielectric until margin to breakdown is lost.
- Forgetting residual charge, which delays release and can damage sensitive parts.
- Testing only at one humidity and temperature.
- Neglecting dust and contamination, which raise the effective gap.
- Using a single polarity for long holds without addressing charge buildup.

**Conclusion**

Electroadhesive and electrostatic grippers hold objects through electric-field attraction across a thin dielectric layer. Force rises with the square of voltage and falls steeply with dielectric thickness and air gap, so the practical limits are breakdown strength, partial discharge, surface roughness, and charge behavior rather than the idealized capacity. Coulombic, Johnsen–Rahbek, and interdigitated fringing-field designs suit different workpiece materials and release requirements. Reliable systems derate the ideal force heavily, add active discharge and polarity control, and protect operators and workpieces from high voltage and ESD. They are validated by measuring force, shear capacity, and release time on real parts across the expected environment.

**Related Topics**

- Electrostatic chucks for semiconductor wafers and glass panels
- Johnsen–Rahbek effect and dielectric charge transport
- Gecko-inspired dry adhesives and hybrid electroadhesive pads
- Soft robotic grippers and electroadhesive clutches
- Paschen's law, partial discharge, and dielectric breakdown
- High-voltage driver design and safety interlocks
- Dielectric materials, thin films, and encapsulation
- ESD control in automated handling
- Capacitive sensing for part presence and contact detection