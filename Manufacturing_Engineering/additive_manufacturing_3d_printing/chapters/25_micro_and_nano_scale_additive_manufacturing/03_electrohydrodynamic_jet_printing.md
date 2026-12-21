## Electrohydrodynamic Jet Printing


### Overview

**Electrohydrodynamic (EHD) jet printing**, often called **e-jet printing**, is a micro- and nano-scale additive manufacturing process. It uses an electric field, rather than a thermal or piezoelectric pressure pulse, to eject liquid from a nozzle. A voltage applied between a conductive nozzle (or an electrode inside it) and a counter electrode deforms the meniscus of the ink into a **Taylor cone**. A very fine jet or droplet emerges from the cone apex, and its diameter can be far smaller than the nozzle opening.

Conventional inkjet printing produces droplets comparable in size to the nozzle orifice, so resolution is limited to the tens of micrometres. E-jet printing is a related electrostatic ejection process. Sub-micrometre features have been reported, and the ink can have higher viscosity than typical inkjet inks. This makes it a candidate for printed electronics, biosensors, tissue scaffolds, and high-resolution functional patterning.

**Key Points**

- Ejection is driven by **Maxwell electric stress** on a charged liquid meniscus that overcomes surface tension.
- The ejected liquid is much narrower than the nozzle, so resolution is decoupled from nozzle diameter, although nozzle size and flow rate still matter.
- Two broad regimes are used: **continuous cone-jet** writing and **pulsed drop-on-demand (DOD)** printing.
- Ink conductivity, surface tension, viscosity, standoff distance, voltage, and substrate charging all strongly affect stability, so the process window is narrower than for thermal or piezo inkjet.

### Physical Principles

#### Taylor Cone and Force Balance

A conducting liquid held at a nozzle tip is subject to a normal electrostatic stress approximately equal to

$$\sigma_e \approx \frac{1}{2}\varepsilon_0 E^2$$

where $\varepsilon_0$ is the vacuum permittivity and $E$ is the local electric field. Surface tension resists deformation with a capillary pressure of order $2\gamma/R$, where $\gamma$ is the surface tension and $R$ is the local meniscus radius. When the electric stress reaches the capillary pressure, the meniscus elongates. Taylor (1964) showed that a conducting liquid cone can sit in static equilibrium at a half-angle of about 49.3°, which is why the structure is called a Taylor cone. Real cones deviate from this angle depending on flow rate and fluid properties.

A dimensionless **electric Bond number** is a convenient measure of the competition:

$$Bo_e = \frac{\varepsilon_0 E^2 r}{\gamma}$$

Cone formation occurs around $Bo_e \sim 1$. This is an order-of-magnitude criterion, not a sharp threshold.

#### Onset Voltage

For a capillary of outer radius $r$ at standoff distance $h$ from a grounded plane (with $h \gg r$), a widely used approximation due to Smith (1986) is

$$V_{on} \approx \sqrt{\frac{\gamma r\cos\theta}{2\varepsilon_0}}\;\ln\!\left(\frac{4h}{r}\right), \qquad \theta = 49.3^\circ$$

The field at the apex of such a geometry is enhanced relative to the average field $V/h$:

$$E_{tip} \approx \frac{2V}{r\,\ln(4h/r)}$$

Behavior varies with this simple model: [Inference] the effective radius is often set by the wetted meniscus rather than the nozzle's outer radius, and flow rate, ink conductivity, and substrate charging shift the measured onset. Treat the formula as a starting estimate to be calibrated experimentally.

#### Charge Relaxation and Jet Scaling

For a liquid with relative permittivity $\varepsilon_r$ and electrical conductivity $K$, the **charge relaxation time** is

$$\tau_e = \frac{\varepsilon_r\varepsilon_0}{K}$$

In the cone-jet mode, charge is carried mostly at the liquid surface until the jet is formed, and conduction takes over inside the jet. Scaling analyses (Fernández de la Mora and Loscertales, 1994; Gañán-Calvo, 1997) give a characteristic length and current for steady cone-jets at flow rate $Q$:

$$d_j \sim \left(\frac{\varepsilon_r\varepsilon_0 Q}{K}\right)^{1/3}, \qquad I \approx f(\varepsilon_r)\sqrt{\frac{\gamma Q K}{\varepsilon_r}}$$

The numerical prefactors are empirical. Lower flow rate and higher conductivity give thinner jets, and measured jets are often larger than the characteristic length. Use these relations for trends, not absolute predictions.

#### Charged Droplet Stability

A charged droplet of radius $a$ becomes unstable when its charge exceeds the **Rayleigh limit**:

$$q_R = 8\pi\sqrt{\varepsilon_0\gamma a^3}$$

Above this charge the droplet emits fine jets or fissions. This matters in electrospray and pulsed e-jet printing because evaporating charged droplets can shed charge or split.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img">
<title>Electrohydrodynamic Jet Printing Setup (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">EHD Jet Printing Setup (svg_diagram)</text>
<polygon points="300,40 400,40 370,150 330,150" fill="#bbbbbb" stroke="#555" stroke-width="1.5" />
<polygon points="332,150 368,150 350,200" fill="#6fa8dc" stroke="#1f5fa8" stroke-width="1.2" />
<line x1="350" y1="200" x2="350" y2="298" stroke="#1f5fa8" stroke-width="2" />
<rect x="200" y="300" width="300" height="14" fill="#d9d9d9" stroke="#777" />
<rect x="200" y="314" width="300" height="14" fill="#888888" stroke="#555" />
<ellipse cx="350" cy="298" rx="18" ry="3" fill="#1f5fa8" />
<rect x="40" y="150" width="120" height="50" fill="#fff2cc" stroke="#b8860b" stroke-width="1.5" />
<text x="100" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">HV Supply</text>
<polyline points="160,170 250,170 250,80 318,80" fill="none" stroke="#cc0000" stroke-width="1.8" />
<polyline points="100,200 100,321 200,321" fill="none" stroke="#333" stroke-width="1.8" />
<path d="M 335,150 Q 300,230 300,298" fill="none" stroke="#cc4125" stroke-width="1.2" stroke-dasharray="5 4" />
<path d="M 365,150 Q 400,230 400,298" fill="none" stroke="#cc4125" stroke-width="1.2" stroke-dasharray="5 4" />
<text x="418" y="75" font-family="sans-serif" font-size="12" fill="#222">Nozzle (glass or metal-coated capillary)</text>
<text x="372" y="185" font-family="sans-serif" font-size="12" fill="#1f5fa8">Taylor cone</text>
<text x="362" y="250" font-family="sans-serif" font-size="12" fill="#1f5fa8">Jet</text>
<text x="420" y="245" font-family="sans-serif" font-size="12" fill="#cc4125">E-field</text>
<text x="510" y="311" font-family="sans-serif" font-size="12" fill="#222">Substrate</text>
<text x="510" y="326" font-family="sans-serif" font-size="12" fill="#222">Grounded counter electrode</text>
<line x1="470" y1="150" x2="470" y2="298" stroke="#333" stroke-width="1" />
<line x1="464" y1="150" x2="476" y2="150" stroke="#333" stroke-width="1" />
<line x1="464" y1="298" x2="476" y2="298" stroke="#333" stroke-width="1" />
<text x="480" y="228" font-family="sans-serif" font-size="12" fill="#222">standoff h</text>
<text x="350" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Illustrative schematic, not to scale</text>
</svg>

### Operating Modes

The ejection mode depends mainly on voltage, flow rate, and ink properties. Mode boundaries shift with every ink and nozzle.

| Mode | Description | Printing Relevance |
| --- | --- | --- |
| Dripping | Gravity and capillary forces dominate, and large drops form at low field | Not useful for fine printing |
| Micro-dripping / pulsating | Meniscus charges and relaxes, and small droplets are emitted periodically | Basis for DOD printing |
| Cone-jet | Stable Taylor cone with a continuous thin jet | Continuous line writing |
| Multi-jet | Several jets from one meniscus at higher field | Generally undesirable, or used for arrays |
| Unstable / whipping | Jet bends and deposits chaotically, and sparks may occur | Avoided |

### System Architecture

```mermaid
flowchart LR
    INK[Ink Reservoir] --> FEED[Pressure or Syringe Pump]
    FEED --> NOZ[Nozzle]
    HV[High-Voltage Supply: DC or Pulsed] --> NOZ
    NOZ --> JET[Taylor Cone and Jet]
    JET --> SUB[Substrate on Counter Electrode]
    STAGE[XY(Z) Motion Stage] --> SUB
    CAM[Camera / Current Monitor] -.-> NOZ
    CTRL[Controller: path, voltage, timing] --> HV
    CTRL --> STAGE
    CTRL --> FEED
```

#### Components

- **Nozzle:** pulled glass capillaries with a metal coating, or metal needles, with inner diameters from sub-micrometre to tens of micrometres. Smaller nozzles give finer features but clog more easily and need higher fields at the apex. MEMS and multi-nozzle arrays exist for parallel printing.
- **Ink delivery:** a syringe pump, pressure controller, or the electric field itself can supply liquid. Very low and stable flow rates (picolitres per second and below) are needed for fine cone-jets.
- **High-voltage source:** DC supplies of hundreds of volts to a few kilovolts are typical. Pulsed or modulated waveforms are used for DOD printing.
- **Counter electrode and substrate:** a grounded plate or conductive stage under the substrate. Substrate conductivity and thickness change the field and the charge dissipation.
- **Motion stage:** XY(Z) stages synchronize substrate motion with jet deposition. The stage speed must match the jet's deposition rate for straight, continuous lines.
- **Monitoring:** a camera views the cone and meniscus, and a current monitor on the ground line indicates the jet mode. Environmental control (humidity, temperature) improves repeatability.

### Inks and Substrates

**Ink Requirements**

- **Surface tension $\gamma$:** lower values reduce onset voltage, but too low promotes multi-jetting.
- **Conductivity $K$:** moderate conductivity supports stable cone-jets. Very high conductivity leads to large currents and thicker jets, and very low conductivity can prevent a stable cone. [Inference] Good windows are often found by adding small amounts of salt or polar solvent and testing.
- **Viscosity:** typical e-jet inks span roughly 1 to several hundred mPa·s. Highly viscous inks reduce jet breakup (useful for fibres) but require higher voltage or heating.
- **Volatility:** low-volatility solvents reduce nozzle clogging. Rapid evaporation after deposition helps retain feature shape.
- **Particle loading:** nanoparticles must be much smaller than the nozzle opening and well dispersed to avoid clogging.

**Typical Ink Classes**

| Ink Class | Examples | Purpose |
| --- | --- | --- |
| Metal nanoparticle inks | Silver, gold | Conductive lines, electrodes |
| Conducting polymers | PEDOT:PSS | Flexible electronics |
| Semiconductor / quantum dot | CdSe/ZnS-type QDs, organic semiconductors | Displays, photodetectors |
| Polymer solutions and melts | PEO, PVP, PCL, UV-curable resins | Structures, fibres, scaffolds |
| Biomaterials | Alginate, collagen, protein inks | Biosensors, tissue engineering |
| Sol-gel / ceramic precursors | Oxide precursors | Dielectrics, insulating layers |

**Substrate Considerations**

- Conductive or semi-conductive substrates (ITO glass, silicon) dissipate charge and support stable deposition.
- Insulating substrates (glass, polymer films) accumulate charge, which can deflect the jet, repel later droplets, and cause arcing. A grounded counter electrode beneath a thin substrate helps.
- Surface energy affects wetting and final line width. Surface treatments (plasma, silanization) tune contact angle.

### Process Parameters

| Parameter | Effect | Typical Direction |
| --- | --- | --- |
| Voltage $V$ | Sets mode: higher voltage moves from dripping to cone-jet to multi-jet | Operate in the stable cone-jet window |
| Standoff $h$ | Smaller standoff raises field and improves placement accuracy | Tens of micrometres (nano e-jet) up to a few millimetres |
| Flow rate $Q$ | Controls jet diameter and deposited volume | Low and stable |
| Stage speed $v$ | Sets line width and continuity | Matched to deposition rate |
| Nozzle diameter | Limits minimum meniscus and clogging risk | Sub-micrometre to ~10 µm |
| Pulse waveform (DOD) | Base voltage, pulse amplitude, width, frequency set drop volume and rate | Tuned per ink |
| Ambient humidity/temperature | Affect evaporation and charge dissipation | Controlled |

**Mass Conservation for Line Writing**

For a continuous line written at stage speed $v$ with ink flow rate $Q$ and dissolved or suspended solids volume fraction $\phi$, the dried cross-sectional area is approximately

$$A_{dry} \approx \frac{\phi\,Q}{v}$$

For a parabolic-cap line profile of width $w$, the dried height is $h_{dry} \approx 3A_{dry}/(2w)$. This ignores coffee-ring effects, shrinkage, and wetting, so it is a first estimate.

**Speed Matching**

- If the stage is too slow relative to the jet, the jet deposits more material than the stage advances, which causes bulges, wavy lines, or coiling.
- If the stage is too fast, the jet is stretched and may break, producing discontinuous lines.

### Variants

- **Continuous cone-jet e-jet printing:** a steady jet writes continuous lines. It is well suited to interconnects and electrodes.
- **Pulsed DOD e-jet printing:** voltage pulses on top of a base voltage eject single droplets on demand. Park et al. (*Nature Materials*, 2007) demonstrated high-resolution e-jet printing with fine nozzles and sub-micrometre features.
- **Near-field electrospinning (NFES):** a short working distance (about a millimetre) lets a polymer jet be placed accurately before the whipping instability develops (Sun et al., *Nano Letters*, 2006).
- **Melt electrowriting (MEW):** a molten polymer jet is written directly into controlled fibre scaffolds with micrometre-scale diameters (Brown, Dalton and Hutmacher, *Advanced Materials*, 2011).
- **Electrostatic autofocusing of nanodroplets:** charge on an insulating substrate focuses subsequent droplets onto the same spot, enabling printing of small 3D nanostructures such as pillars (Galliker et al., *Nature Communications*, 2012).
- **High-aspect-ratio nanodrip printing:** repeated droplet stacking creates tall metal grid lines (Schneider et al., *Advanced Functional Materials*, 2016).
- **Multi-nozzle and array printing:** MEMS nozzle arrays raise throughput, though uniformity between nozzles is a challenge. [Unverified] Specific array sizes and uniformity figures vary between reports.

### Workflow

```mermaid
flowchart TD
    A[Define Pattern and Feature Size] --> B[Select Ink and Nozzle]
    B --> C[Characterize Ink: surface tension, conductivity, viscosity]
    C --> D[Set Standoff and Locate Substrate]
    D --> E[Find Stable Mode: ramp voltage while watching cone and current]
    E --> F[Calibrate Flow and Stage Speed to Match Line Width]
    F --> G[Print Pattern]
    G --> H[Cure or Sinter: thermal, UV, photonic]
    H --> I[Inspect: optical, SEM, profilometry, electrical test]
```

**Post-Processing**

- Metal nanoparticle inks are sintered (thermal, photonic, or laser) to obtain conductivity. Sintering can change feature height and width.
- Polymer and resin structures may be UV or thermally cured.
- Biomaterials may need crosslinking in a bath or by vapour.
- Printed features are inspected by optical microscopy, SEM, and profilometry, and electrical lines by resistance measurements.

### Example

The script below estimates the onset voltage, the tip field, and the electric Bond number for two nozzle geometries. It also computes the Rayleigh charge for a 1 µm droplet, a charge relaxation time, a jet length scale, and a dried line height from mass conservation. These are simplified models with empirical prefactors, so the numbers show trends and must be calibrated experimentally.

```python
import math

EPS0 = 8.854e-12  # F/m

def onset_voltage(gamma, r_outer, h, theta_deg=49.3):
    """Smith-type onset voltage for a needle/capillary-to-plane geometry (approximate)."""
    th = math.radians(theta_deg)
    return math.sqrt(gamma * r_outer * math.cos(th) / (2 * EPS0)) * math.log(4 * h / r_outer)

def tip_field(V, r, h):
    """Approximate apex field of a hyperboloid-plane geometry [V/m]."""
    return 2 * V / (r * math.log(4 * h / r))

def electric_bond(E, r, gamma):
    return EPS0 * E**2 * r / gamma

def rayleigh_charge(gamma, radius):
    return 8 * math.pi * math.sqrt(EPS0 * gamma * radius**3)

def relaxation_time(eps_r, K):
    return eps_r * EPS0 / K

def jet_length_scale(eps_r, Q, K):
    return (eps_r * EPS0 * Q / K) ** (1 / 3)

def dry_line(Q, v, phi, width):
    """Dried parabolic-cap line height from mass conservation."""
    area = phi * Q / v
    return area, 3 * area / (2 * width)

gamma = 0.030   # N/m
cases = {"nano e-jet": (5e-6, 50e-6), "conventional": (100e-6, 1e-3)}
for name, (r, h) in cases.items():
    V = onset_voltage(gamma, r, h)
    E = tip_field(V, r, h)
    print(f"{name:13s} r={r*1e6:6.1f} um h={h*1e6:7.1f} um  V_on={V:7.0f} V  "
          f"E_tip={E/1e6:6.1f} V/um  Bo_e={electric_bond(E, r, gamma):.2f}")

print(f"Rayleigh charge, 1 um droplet: {rayleigh_charge(gamma, 1e-6):.3e} C "
      f"({rayleigh_charge(gamma, 1e-6)/1.602e-19:.0f} e)")
print(f"Relaxation time (eps_r=20, K=1e-4 S/m): {relaxation_time(20, 1e-4)*1e6:.2f} us")
Q = 1e-15  # 1 pL/s in m^3/s
print(f"Jet length scale (Q=1 pL/s, eps_r=20, K=1e-4 S/m): {jet_length_scale(20, Q, 1e-4)*1e9:.0f} nm")

area, h_dry = dry_line(Q=1e-15, v=1e-3, phi=0.10, width=0.5e-6)
print(f"Dry cross-section = {area*1e12:.3f} um^2, dry height = {h_dry*1e9:.0f} nm")
```

**Output**

```text
nano e-jet    r=   5.0 um h=   50.0 um  V_on=    274 V  E_tip=  29.7 V/um  Bo_e=1.30
conventional  r= 100.0 um h= 1000.0 um  V_on=   1226 V  E_tip=   6.6 V/um  Bo_e=1.30
Rayleigh charge, 1 um droplet: 1.295e-14 C (80855 e)
Relaxation time (eps_r=20, K=1e-4 S/m): 1.77 us
Jet length scale (Q=1 pL/s, eps_r=20, K=1e-4 S/m): 121 nm
Dry cross-section = 0.100 um^2, dry height = 300 nm
```

**Interpretation**

- Shrinking the nozzle and standoff cuts the onset voltage from over a kilovolt to a few hundred volts, but the required apex field rises (about 30 V/µm compared with about 7 V/µm). This is the trade-off behind small-nozzle e-jet printing.
- The electric Bond number comes out equal in both cases because the onset formula is itself built from a stress balance at cone formation. It confirms that the formula and the $Bo_e\sim1$ criterion are consistent, not that the physics is exact.
- A 1 µm droplet can carry on the order of $10^5$ elementary charges before reaching the Rayleigh limit, so evaporation of a charged droplet can trigger fission.
- The jet length scale of about 120 nm shows how low flow rates and moderate conductivity lead to jets far below the nozzle size. Actual printed lines are usually wider because of spreading and evaporation dynamics.
- At 1 pL/s and 1 mm/s with 10% solids, the dried cross-section is 0.1 µm². A 0.5 µm wide line would then be about 300 nm tall under the parabolic profile assumption.

### Defects and Mitigation

| Defect | Likely Cause | Typical Mitigation |
| --- | --- | --- |
| Nozzle clogging | Particle aggregation, solvent evaporation | Filter ink, use low-volatility solvent, humidify, purge |
| Jet instability / whipping | Excess voltage, high flow, wrong standoff | Reduce voltage, shorten standoff, lower flow rate |
| Charge accumulation on substrate | Insulating substrate | Conductive counter electrode, thinner substrates, charge-dissipating layers |
| Coffee-ring / uneven lines | Evaporation-driven flow | Mixed solvents, substrate heating, adjust ink formulation |
| Line breakage or bulging | Speed mismatch between stage and jet | Calibrate stage speed to deposition rate |
| Arcing / electrical breakdown | Field too high or humidity too low | Increase gap, reduce voltage, control ambient conditions |
| Satellite droplets | Jet breakup | Adjust viscosity, voltage waveform, and flow |
| Placement error | Field distortion from previously printed features | Adjust offset, use smaller standoff, correct paths |

Behavior varies with ink, nozzle history, and environment.

### Comparison with Other Micro and Nano Additive Processes

| Process | Typical Feature Size | Strengths | Limits |
| --- | --- | --- | --- |
| E-jet printing | Sub-micrometre to ~10 µm | High resolution, wide ink choice, 2D and some 3D | Narrow process window, charging issues, slow single-nozzle speed |
| Piezo/thermal inkjet | ~20–50 µm | Mature, high throughput, reliable | Resolution tied to nozzle size, limited viscosity |
| Aerosol jet | ~10 µm | Non-contact, 3D surfaces | Overspray, aerosol control |
| Direct ink writing | ~1–100 µm | Wide materials, high viscosity | Resolution tied to nozzle size |
| Two-photon polymerization | ~100 nm–µm | True 3D, high resolution | Slow, limited materials |

Values are typical and vary by system.

### Applications

- **Printed electronics:** fine conductive lines, transparent metal-grid electrodes, thin-film transistor electrodes, and interconnect repair.
- **Displays and photonics:** quantum dot and organic light-emitting patterning, photodetectors, nanowire alignment.
- **Sensors and biosensors:** biomolecule and protein patterning, flexible and wearable sensors.
- **Tissue engineering:** MEW and e-jet scaffolds with controlled fibre spacing.
- **Micro and nano 3D structures:** pillars and high-aspect-ratio features by layer-wise droplet stacking.
- **MEMS and packaging:** local material deposition and repair on small devices.

Bibliographic details in this document are given from general knowledge and should be verified against the original papers before being cited.

### Safety and Best Practice Notes

- Kilovolt supplies are hazardous. Use interlocks, insulated enclosures, current limiting, and proper grounding.
- Flammable solvents plus high-voltage discharge create an ignition risk. Check the flash point of the ink and avoid sparks.
- Nanoparticle inks need appropriate ventilation, gloves, and waste handling.
- Log voltage, current, standoff, flow, humidity, ink batch, and nozzle ID for repeatability.

**Conclusion**

Electrohydrodynamic jet printing uses electric stress to eject liquid from a nozzle as a jet much narrower than the nozzle itself. This enables sub-micrometre patterning with a wide range of functional inks. Its strengths are resolution, ink flexibility, and non-contact deposition. Its limitations are a narrow stable operating window, sensitivity to charging and environment, clogging with small nozzles, and limited single-nozzle throughput. Reliable use depends on matching ink properties to the cone-jet regime, calibrating onset voltage and flow experimentally, synchronizing stage speed with deposition, and managing substrate charge.

**Related Topics**

- Taylor cone theory and electrohydrodynamic jet stability analysis
- Electrospray and electrospinning fundamentals
- Near-field electrospinning and melt electrowriting for scaffolds
- Nanoparticle ink formulation and sintering methods
- Pulse waveform design for drop-on-demand e-jet printing
- Electrostatic autofocusing and nanodroplet 3D printing
- Multi-nozzle and MEMS e-jet arrays
- Aerosol jet printing and direct ink writing at the microscale
- Printed electronics process integration and metrology