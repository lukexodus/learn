## Powder and Resin Evacuation Features


### Definition and Scope

**Evacuation features** are geometric provisions that let loose powder, uncured resin, solvent, soluble or wax support material, and cleaning fluid leave a part, and let air enter as they leave. They include drain ports, vent ports, flush inlet and outlet pairs, access openings, sloped cavity floors, blended corners, and handling features that let the part be rotated during cleaning.

- **Depowdering** is the removal of unfused powder from a part after a powder-based build.
- **Resin drainage and washing** is the removal of uncured photopolymer from a vat-photopolymerization part.
- **Support evacuation** is the dissolving, melting, or flushing of soluble or wax support from jetted or extruded parts.

Two terms from related topics are used below. The **self-supporting angle** $\alpha_{min}$ is the smallest inclination from the horizontal at which a downward-facing surface builds without support, commonly about 45° in metal powder bed fusion (PBF) and dependent on machine, material, and parameters. **Boundary bias** is the systematic dimensional offset from partially fused or cured material at feature boundaries, which closes holes and thickens struts.

Evacuation is a design requirement, not a post-processing afterthought. A void that cannot be cleaned is not a valid design even if it builds perfectly.

**Key Points**

- Every internal void needs two paths: one for material to leave and one for air to enter. A single small opening usually fails at both.
- Port size is set by the interaction of powder or fluid properties, port diameter, wall length, and cleaning method. Granular flow scales steeply with orifice diameter, and viscous drainage scales more steeply still.
- Geometry inside the void matters as much as the ports. Flat floors, sharp corners, and inverted pockets hold material that a port cannot reach.
- Sealed voids trap material, cannot be verified without computed tomography (CT), and respond unpredictably to heat treatment and post-cure.
- Numeric values in this reference are typical or illustrative. Port sizes, slopes, and cleaning limits must be established by cleaning trials on the target machine, material, powder lot or resin, and cleaning method.

### Consequences of Poor Evacuation

| Residue | Consequence | Typical Process |
| --- | --- | --- |
| **Trapped metal powder** | Added mass, rattling, particles released in service, contamination of fluid circuits | Metal PBF, electron beam melting (EBM), binder jetting |
| **Trapped powder through heat treatment** | Powder partially sinters to walls and becomes impossible to remove | Metal PBF and binder jetting with thermal post-processing |
| **Trapped polymer powder** | Added mass, loose powder escaping later, dimensional inspection errors | Polymer PBF |
| **Trapped uncured resin** | Tacky interior, continued curing, yellowing, leachables, leaks | Vat photopolymerization, material jetting |
| **Trapped solvent or wash fluid** | Swelling, softening, delayed evaporation, pressure on heating | Resin and extrusion parts |
| **Residual soluble or wax support** | Blocked channels, contamination, incomplete dissolution | Material jetting, dual-extrusion |
| **Reactive powder residue** (aluminum, titanium, magnesium alloys) | Fire and dust-ignition hazard during later machining or handling | Metal PBF |

The mass of powder held in a sealed or uncleaned cavity of volume $V_c$ is:

$$m_{trap}=\phi_p\,\rho_s\,V_c$$

where $\phi_p$ is the powder bulk packing fraction (commonly about 0.5 to 0.6 for spherical metal powders) and $\rho_s$ the solid density of the alloy. A 64 cm³ cavity in a dense steel holds on the order of 280 g of loose powder, which can cancel the mass saving that motivated the cavity.

### Process-Specific Evacuation Behavior

| Process | What Fills the Void | Main Evacuation Concern | Typical Response |
| --- | --- | --- | --- |
| **Metal laser PBF** | Loose powder, packing fraction roughly 0.5 to 0.6 | Powder retention in dead zones, cohesion of fine powder, compaction in narrow passages | Drain and vent pairs, sloped floors, air blast and vacuum access |
| **Electron beam melting** | Semi-sintered powder cake from preheating | Cake is mechanically bonded and needs blasting | Larger ports and straight access for blast nozzles |
| **Polymer PBF** (for example PA12) | Loose polymer powder | Hygroscopic, cohesive powder that packs into hollow parts | Escape holes of several millimeters, avoidance of sealed voids |
| **Vat photopolymerization** | Liquid uncured resin | Viscous drainage, suction in cup features, trapped resin that cures later | Paired drain and vent holes, orientation to avoid cups, solvent flushing |
| **Material jetting** | Soluble, breakaway, or wax support | Dissolution rate through small openings | Wide openings, flow paths for agitated bath or water jet |
| **Binder jetting** | Loose powder around a fragile green part | Green-part fragility during depowdering, powder that sinters on if retained | Air-blow access, gentle depowdering, ports sized for low-force clearing |
| **Material extrusion with soluble support** | Dissolvable support in voids | Slow dissolution through small pores | Open geometry, heated and agitated bath, large access ports |
| **Directed energy deposition** | Not applicable to enclosed voids | Internal voids are generally not deposited directly | Machined grooves capped by deposition |

### Governing Physics

#### Granular Flow from an Orifice

For free-flowing granular material draining by gravity through a circular orifice of diameter $D_o$, the empirical Beverloo relation gives the mass flow rate:

$$W=C\,\rho_b\,\sqrt{g}\,\left(D_o-k\,d_p\right)^{5/2}$$

where $\rho_b$ is the bulk density, $g$ is gravitational acceleration, $d_p$ is the particle diameter, and $C$ and $k$ are empirical constants (values near 0.58 and 1.5 are commonly quoted for coarse spherical particles). Three consequences follow:

- Flow rate rises as roughly the 2.5 power of the effective opening, so doubling the port diameter raises flow rate by a factor of about 5.7.
- Flow stops when $D_o$ approaches $k\,d_p$, the kinematic blockage limit. Ports must be many particle diameters wide.
- The relation was developed for coarse, free-flowing particles. Fine, cohesive additive manufacturing (AM) powders deviate from it, so it supplies a trend and not a prediction. [Inference] Final port sizes should come from cleaning trials.

Inverting the relation gives the port diameter needed for a target flow rate $W_{target}$:

$$D_o=k\,d_p+\left(\frac{W_{target}}{C\,\rho_b\,\sqrt{g}}\right)^{2/5}$$

**Cohesive arching and ratholing.** Cohesive powders form stable arches over openings and stable vertical channels (ratholes) in flat-bottom cavities. In Jenike's hopper-flow theory the minimum outlet to avoid arching scales as:

$$D_{crit}\approx\frac{H(\theta)\,f_c}{\rho_b\,g}$$

where $f_c$ is the unconfined yield strength of the consolidated powder (measured in a shear cell, for example under ASTM D6128) and $H(\theta)$ is a dimensionless factor that depends on wall slope. A more cohesive powder, larger $f_c$, or a shallower wall slope requires a larger outlet. Steeper, smoother walls promote mass flow.

**Example**

Mass flow and evacuation time for a titanium alloy powder (bulk density 2400 kg/m³, mean particle diameter 40 µm) through a single port, and the port needed for a target evacuation time.

```python
import math

C, K = 0.58, 1.5            # Beverloo constants (illustrative)
RHO_B = 2400.0              # kg/m3, bulk density
G = 9.81                    # m/s2
D_P = 40e-6                 # m, mean particle diameter
MASS_G = 100.0              # g of powder to evacuate

PREFACTOR = C * RHO_B * math.sqrt(G)

def flow_kg_s(d_mm):
    return PREFACTOR * (d_mm * 1e-3 - K * D_P) ** 2.5

def required_d_mm(w_target_g_s):
    w = w_target_g_s / 1000.0
    return ((w / PREFACTOR) ** 0.4 + K * D_P) * 1e3

print(f"{'d (mm)':>8}{'W (g/s)':>10}{'t, 100 g (s)':>14}")
for d in (2.0, 3.0, 5.0, 8.0):
    w = flow_kg_s(d) * 1000.0
    print(f"{d:>8.1f}{w:>10.2f}{MASS_G / w:>14.1f}")

target = MASS_G / 10.0
print(f"required port for {MASS_G:.0f} g in 10 s: {required_d_mm(target):.2f} mm")
```

**Output**

```text
  d (mm)   W (g/s)  t, 100 g (s)
     2.0      0.72         138.4
     3.0      2.04          48.9
     5.0      7.48          13.4
     8.0     24.49           4.1
required port for 100 g in 10 s: 5.61 mm
```

Going from a 2 mm to a 5 mm port cuts the evacuation time of the same powder mass by roughly a factor of ten. The values are illustrative and idealize the powder as free-flowing, with a single vertical port and no obstruction.

#### Powder Properties That Control Evacuation

| Property | Indicator | Effect on Evacuation |
| --- | --- | --- |
| **Flowability** | Hall flow time (ISO 4490 or ASTM B213 funnels) | Slow or no flow through a standard funnel warns of arching and sticking |
| **Cohesion** | Hausner ratio $HR=\rho_{tap}/\rho_b$ | Values below about 1.25 are commonly read as free-flowing and above about 1.4 as cohesive |
| **Angle of repose** | Static pile slope | Steeper repose angles need steeper floors and larger ports |
| **Moisture** | Moisture content, humidity | Capillary bridges raise cohesion, and polymer powders such as PA12 are hygroscopic |
| **Particle size distribution** | $d_{10}$, $d_{50}$, $d_{90}$ | Fine fractions increase cohesion and static charging, and coarse fractions set the minimum opening |
| **Particle shape** | Sphericity | Irregular particles interlock and arch more easily |
| **Electrostatic charge** | Dry-air handling | Charged fine powder adheres to walls |

Thresholds are commonly cited screening values and vary between references. The lot-specific measurements matter more than any table value.

#### Liquid Drainage: Retention and Counter-Current Flow

A liquid drains from a closed volume only if air can replace it. Two physical limits govern small ports.

**Capillary retention.** A liquid that wets the surface can hold a meniscus across a hole of diameter $d$ that supports a pressure of about $4\gamma\cos\theta/d$, where $\gamma$ is the surface tension and $\theta$ the contact angle. A liquid column of height $h$ is retained when:

$$\rho\,g\,h<\frac{4\,\gamma\cos\theta}{d}\quad\Longleftrightarrow\quad d<\frac{4\,\gamma\cos\theta}{\rho\,g\,h}$$

**Counter-current flow through a single opening.** If one port must carry liquid out and air in at the same time, the Eötvös number $Eo=\rho g d^{2}/\gamma$ decides whether this can happen. Classical results for bubble motion in vertical liquid-filled tubes show that bubbles do not rise when $Eo$ is below about 3.4, which gives a critical diameter:

$$d_{Eo}=\sqrt{\frac{Eo_{crit}\,\gamma}{\rho\,g}},\qquad Eo_{crit}\approx3.37$$

Below $d_{Eo}$, a single vertical port cannot exchange liquid and air through the same opening, so the cavity drains slowly or not at all. [Inference] The threshold comes from smooth vertical tubes. Rough printed ports, inclined ports, and viscous resins shift the practical value, so it is a screening number. It is the physical reason that drain and vent ports are paired.

**Example**

```python
import math

G, H = 9.81, 0.040       # m/s2, liquid head in meters
EO_CRIT = 3.37           # critical Eotvos number, vertical tube

liquids = {  # density kg/m3, surface tension N/m (illustrative room-temperature values)
    "photopolymer resin": (1100.0, 0.035),
    "isopropanol":        (786.0,  0.0217),
    "water":              (997.0,  0.072),
}

print(f"{'liquid':<20}{'retention d (mm)':>18}{'counterflow d (mm)':>20}")
for name, (rho, gamma) in liquids.items():
    d_ret = 4 * gamma / (rho * G * H)
    d_eo = math.sqrt(EO_CRIT * gamma / (rho * G))
    print(f"{name:<20}{d_ret * 1e3:>18.2f}{d_eo * 1e3:>20.2f}")
```

**Output**

```text
liquid                retention d (mm)  counterflow d (mm)
photopolymer resin                0.32                3.31
isopropanol                       0.28                3.08
water                             0.74                4.98
```

For a 40 mm head, holes smaller than about 0.3 mm can hold resin against gravity, and a single vertical hole smaller than about 3 mm cannot reliably pass liquid and air at once. These numbers set a lower bound only. Viscous resistance usually requires larger ports in practice.

#### Viscous Drainage Scaling

For laminar flow through a port of diameter $d$ and length $L$, the Hagen-Poiseuille relation gives:

$$Q=\frac{\pi\,d^{4}\,\Delta p}{128\,\mu\,L}\quad\Longrightarrow\quad t_{drain}\propto\frac{\mu\,L}{d^{4}}$$

where $\mu$ is the dynamic viscosity and $\Delta p$ the driving pressure (here $\rho g h$ from the liquid head). The sensitivity of drain time to port diameter depends on the flow regime:

- Long ports in creeping flow follow $t\propto d^{-4}$.
- Thin-wall ports in creeping flow follow Sampson's orifice result $Q=d^{3}\Delta p/(24\mu)$, so $t\propto d^{-3}$.
- Inertial flow through an orifice gives $Q\propto d^{2}$, so $t\propto d^{-2}$.

The fourth-power law is therefore the upper bound on sensitivity. All three show that a small increase in port diameter pays off strongly.

Viscosity of photopolymer resins falls steeply with temperature, and an Arrhenius (Andrade) form is a common model:

$$\mu(T)=\mu_0\exp\!\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_0}\right)\right]$$

with $E_a$ an activation energy for viscous flow, $R$ the gas constant, and temperatures in kelvin. Warm washing is therefore a lever on drain time, bounded by resin and part limits.

**Example**

Relative drain time (proportional to $\mu/d^{4}$) against a 6 mm port at 25 °C, with an illustrative activation energy of 40 kJ/mol.

```python
import math

R, EA = 8.314, 40_000.0            # J/(mol K), J/mol (illustrative)
T0, T1 = 298.15, 313.15            # K, 25 C and 40 C
D_REF = 6.0                        # mm, reference port diameter

visc_ratio = math.exp(EA / R * (1 / T1 - 1 / T0))
print(f"viscosity ratio 40C/25C = {visc_ratio:.2f}")

print(f"{'d (mm)':>8}{'25 C':>10}{'40 C':>10}")
for d in (2.0, 3.0, 4.0, 6.0):
    rel_25 = (D_REF / d) ** 4
    rel_40 = rel_25 * visc_ratio
    print(f"{d:>8.1f}{rel_25:>10.2f}{rel_40:>10.2f}")
```

**Output**

```text
viscosity ratio 40C/25C = 0.46
  d (mm)      25 C      40 C
     2.0     81.00     37.39
     3.0     16.00      7.39
     4.0      5.06      2.34
     6.0      1.00      0.46
```

A 2 mm port needs up to about 81 times the drain time of a 6 mm port at the same temperature under the fourth-power bound. Warming from 25 °C to 40 °C roughly halves every entry. The fourth-power scaling is the conservative case, and the real gain from a larger port is smaller for short ports.

### Evacuation Feature Catalog

| Feature | Purpose | Key Design Notes |
| --- | --- | --- |
| **Drain port** | Lets powder or liquid leave under gravity | Place at the lowest point of each cavity region in the cleaning orientation |
| **Vent port** | Lets air enter as material leaves, and prevents suction | Place at the highest point, away from the drain |
| **Flush inlet and outlet pair** | Forces cleaning fluid through a passage | Position at opposite ends of the passage to sweep the whole volume |
| **Access or inspection port** | Admits a blast nozzle, vacuum tube, or borescope | Size to the tool, and keep line of sight where practical |
| **Cross-bore cleaning hole** | Clears a dead-end gallery through an intersecting passage | Plan how it will be closed afterward |
| **Weep hole in lattice or shell** | Releases powder or fluid from lattice-filled or double-wall regions | Spread holes so that no sub-volume lacks an exit |
| **Sloped floor** | Directs material to the drain | Steeper than the powder's angle of repose, which is often in the range of about 30° to 45° for AM powders |
| **Blended corner or fillet** | Removes pockets where powder compacts | Use on up-facing internal corners, since down-facing roof edges need a chamfer |
| **Handling lug or fixture feature** | Allows rotation, tapping, and tumbling | Keep away from critical faces |
| **Plug seat** | Receives a threaded plug, ball, cap, or weld | Leave stock and a boss around the port |
| **Breakable or machinable cap** | Closes a port after cleaning | Plan the finishing step and any pressure rating |

### Port Design

#### Number and Placement

In a given cleaning orientation, every local minimum of the cavity floor is a place where powder or liquid collects. The number of drain ports needed is at least the number of such minima:

$$N_{drain}\ge N_{min}(\text{orientation})$$

For liquids, each local maximum of the cavity roof traps air unless it is vented:

$$N_{vent}\ge N_{max}(\text{orientation})$$

Cleaning also rotates the part, so a design can rely on more than one orientation, but each orientation must satisfy the rule for the way it is used. Place drain and vent ports far apart so that fluid and air do not compete for the same path, and keep them away from sealing faces, bearing faces, and cosmetic surfaces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" role="img" aria-label="Good and poor evacuation layouts for an internal cavity">
<title>Drain and Vent Layout for an Internal Cavity (svg_diagram)</title>
<rect x="5" y="5" width="630" height="330" fill="none" stroke="#555" stroke-width="1.5" rx="8" />
<text x="320" y="26" text-anchor="middle" font-size="14" font-family="sans-serif" font-weight="bold">Drain and Vent Layout for an Internal Cavity (svg_diagram)</text>
<rect x="40" y="70" width="240" height="170" fill="#d9dee6" stroke="#1f4e79" stroke-width="2" />
<polygon points="60,100 260,100 260,165 180,210 140,210 60,165" fill="#ffffff" stroke="#1f4e79" stroke-width="2" />
<rect x="140" y="210" width="40" height="30" fill="#ffffff" stroke="#1f4e79" stroke-width="2" />
<rect x="200" y="70" width="30" height="30" fill="#ffffff" stroke="#1f4e79" stroke-width="2" />
<line x1="215" y1="42" x2="215" y2="68" stroke="#333" stroke-width="2" marker-end="url(#evacArrow)" />
<text x="228" y="56" font-size="11" font-family="sans-serif">air in (vent)</text>
<line x1="160" y1="245" x2="160" y2="282" stroke="#333" stroke-width="2" marker-end="url(#evacArrow)" />
<text x="172" y="268" font-size="11" font-family="sans-serif">powder or resin out (drain)</text>
<text x="160" y="140" text-anchor="middle" font-size="11" font-family="sans-serif">sloped floor</text>
<text x="160" y="156" text-anchor="middle" font-size="11" font-family="sans-serif">to a low-point drain</text>
<text x="160" y="304" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#2e7d32">Recommended: drain at low point,</text>
<text x="160" y="319" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#2e7d32">vent at high point, no dead zones</text>
<rect x="360" y="70" width="240" height="170" fill="#d9dee6" stroke="#1f4e79" stroke-width="2" />
<rect x="380" y="100" width="200" height="100" fill="#ffffff" stroke="#1f4e79" stroke-width="2" />
<rect x="470" y="200" width="20" height="40" fill="#ffffff" stroke="#1f4e79" stroke-width="2" />
<polygon points="380,200 380,175 405,200" fill="#e57373" stroke="#c62828" stroke-width="1" />
<polygon points="580,200 580,175 555,200" fill="#e57373" stroke="#c62828" stroke-width="1" />
<text x="480" y="130" text-anchor="middle" font-size="11" font-family="sans-serif">air lock: no vent</text>
<text x="480" y="160" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#c62828">powder left in corners (red)</text>
<line x1="480" y1="245" x2="480" y2="282" stroke="#333" stroke-width="2" marker-end="url(#evacArrow)" />
<text x="492" y="268" font-size="11" font-family="sans-serif">slow, partial drain</text>
<text x="480" y="304" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#c62828">Poor: flat floor, one small port,</text>
<text x="480" y="319" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#c62828">no vent</text>
</svg>

#### Size Guidance

The values below are common starting points from design guides and are illustrative. They vary by machine, powder, resin, cavity volume, and cleaning method.

| Process | Typical Minimum Port Diameter | Notes |
| --- | --- | --- |
| Metal laser PBF, small cavity | About 2 to 3 mm | Larger cavities and long passages need larger ports |
| Metal laser PBF, large cavity | About 5 mm or more | Size from Beverloo-type estimates and cleaning trials |
| EBM | About 5 mm or more | Sintered cake requires blast access |
| Polymer PBF | About 3.5 to 5 mm or more | Cohesive, hygroscopic powder |
| Vat photopolymerization | About 2 to 3.5 mm or more, with at least two ports | Viscous resin and counter-current limits |
| Material jetting and soluble support | Wide openings | Dissolution rate depends on opening area and agitation |
| Binder jetting | Several millimeters | Green-part fragility limits air-blow force |

#### Port Shape and Printability

- **Horizontal ports:** large round holes with horizontal axes contain a near-horizontal crown. Use a teardrop or diamond section above the diameter at which the crown fails in the process, so the port holds its size.
- **Boundary bias:** printed holes close by $2b$, where $b$ is the one-sided bias. A nominal 2.0 mm port with $b=0.08$ mm builds near 1.84 mm, so small ports are oversized in the data.
- **Roughness:** rough port walls raise flow resistance and give powder something to adhere to, particularly on down-skin surfaces.
- **Stress concentration:** a circular hole in a plate under uniaxial tension raises local stress to about three times the nominal value. Place ports in low-stress regions or reinforce them with a boss.

#### Closing Ports

Plan how each port will be closed before the design is frozen.

| Closure | Notes |
| --- | --- |
| Threaded plug with sealant | Leave a boss, a tap-drill-size hole, and thread length |
| Pressed ball or cap | Needs a machined seat and bore tolerance |
| Welded or brazed cap | Needs weld access and consideration of heat input and leak path |
| Adhesive or cured-resin plug | Suits low-pressure, non-critical sealing, and trapped uncured resin must not remain |

Closure features add stock, and the closure itself can be a leak or fatigue site in pressure-containing parts.

### Internal Geometry That Helps or Hinders Evacuation

**Geometry that helps**

- **Sloped or conical floors** that converge on the drain, steeper than the powder's angle of repose.
- **Blended internal corners** at up-facing junctions, replacing sharp pockets.
- **Smooth, gently curved channels** with generous bend radii.
- **Pitched or ogive roofs** that meet the self-supporting angle and also guide air to the vent.
- **Straight line of sight** from at least one port through each passage, for blast nozzles and borescopes.
- **Short blind lengths:** keep blind passages short relative to their diameter.

**Geometry that hinders**

- **Flat floors** that collect a layer of powder or resin.
- **Inverted pockets and bowl shapes** that trap material when the part is oriented for draining.
- **Sharp internal corners** where powder compacts.
- **Narrow, tortuous passages** where powder bridges.
- **Dead-end galleries** with large length-to-diameter ratio.
- **Thin horizontal shelves** that hold a film of liquid.

#### Lattice and Porous Regions

Material must pass through the lattice openings to reach a port. For a simple cubic cell of edge $L$ and strut diameter $d_s$, the free opening on a cell face is approximately:

$$w_{open}\approx L-d_s-2b$$

where $b$ is the one-sided strut thickening from boundary bias. A cell with $L=2.5$ mm, $d_s=0.5$ mm, and $b=0.08$ mm gives $w_{open}\approx1.84$ mm. A usable opening must exceed a minimum set by cleaning trials, which depends on particle size distribution, powder cohesion, and cleaning method.

Sheet-based lattices such as triply periodic minimal surface structures generally clear more easily than strut lattices because their pore networks are smooth and continuous. Lattice-filled cavities still need ports, since the lattice only helps within the volume it fills.

### Sealed Voids: Thermal and Pressure Risks

A void with no port holds whatever surrounded it during the build. Heating that closed volume also raises the pressure of the trapped gas. For a fixed amount of ideal gas in a rigid volume, the absolute pressure scales with absolute temperature:

$$\frac{P_2}{P_1}=\frac{T_2}{T_1}$$

Starting from 101.325 kPa at 20 °C (293.15 K):

| Temperature | Pressure Ratio | Absolute Pressure |
| --- | --- | --- |
| 60 °C (typical resin post-cure range) | 1.14 | About 115 kPa |
| 200 °C | 1.61 | About 164 kPa |
| 800 °C (stress-relief range for some alloys) | 3.66 | About 371 kPa |

The ideal-gas figures ignore vapor pressure, which can dominate when resin, solvent, or moisture is present, and ignore outgassing from trapped powder. In thin-walled sealed hollow prints the pressure can deform or burst the wall. [Inference] Closed internal voids also respond to hot isostatic pressing and sintering cycles in ways that depend on wall thickness, trapped gas, and trapped powder, so a sealed void that must survive thermal or pressure processing is a risk to be validated and not a default design.

Sealed cavities are acceptable only when the trapped material is part of the design, as in particle-damping structures. In that case the powder mass, the cavity fill fraction, and the behavior in thermal cycles must be specified and verified.

### Removal Methods and Equipment

| Method | Typical Use | Limitations |
| --- | --- | --- |
| **Compressed-air blowing** | Dry powder from open cavities and channels | Dust control, inert handling for reactive powders, limited reach into long blind passages |
| **Vacuum extraction** | Bulk powder from large ports | Needs adequate port diameter |
| **Vibration, tapping, and tumbling** | Loosening compacted powder | Risk to thin walls and fragile green parts |
| **Ultrasonic cleaning** | Fine-feature cleaning in solvent or water | Can fracture fragile features and needs thorough drying |
| **Blast cleaning (powder recovery systems)** | EBM sintered cake | Needs line of sight for the nozzle |
| **Fluid flushing and agitated wash** | Resin, soluble support, cleaning fluid | Needs inlet and outlet ports and flow paths |
| **Centrifugal or spin cleaning** | Resin removal from complex parts | Mechanical loading of the part during the spin |
| **Heated wash or melt-out** | Lowers resin viscosity or melts wax support | Part and resin temperature limits |
| **Chemical and electrochemical processes** | Residual cake or roughness removal | Removes wall material, which must be allowed for in the design |

**Safety.** Metal powders of aluminum, titanium, and magnesium alloys are combustible and can form explosive dust clouds. Follow the powder supplier's safety documentation, local regulations, and combustible-metal practice such as NFPA 484, and control ignition sources, grounding, and dust. Uncured resins are skin sensitizers, and cleaning solvents such as isopropanol are flammable. Verify applicable standards and requirements for the facility and jurisdiction.

### Verification and Acceptance

| Method | What It Verifies | Limitation |
| --- | --- | --- |
| **Weighing before and after cleaning** | Residual mass against the design mass | Needs an accurate reference mass |
| **CT scanning** | Trapped powder, blocked passages, wall integrity | Voxel size limits detection, and dense parts limit penetration |
| **Borescope or endoscope** | Surface condition and cleanliness of accessible passages | Needs line of sight and adequate diameter |
| **Airflow or pressure-drop test** | Passage clear compared with a known-clean reference | Measures the system response, not where a restriction sits |
| **Rinse and particle count** | Particles released into a test fluid | Method depends on the allowed contamination level |
| **Acoustic or rattle check** | Loose material in sealed or semi-sealed parts | Qualitative and insensitive to small amounts |

The residual mass after cleaning is:

$$m_{res}=m_{meas}-\rho_s\,V_{solid}$$

where $m_{meas}$ is the measured part mass, $\rho_s$ the solid density, and $V_{solid}$ the solid volume from the design data, which assumes the part is fully dense and the reference volume is accurate. The residual fill fraction of a cavity is:

$$\phi_{res}=\frac{m_{res}}{\phi_p\,\rho_s\,V_c}$$

Cleanliness extraction and particle-counting methods, such as those in automotive component-cleanliness documents like ISO 16232, are sometimes adapted for AM fluid components. Applicability and limits must be verified for the industry and part.

### Design Workflow

```mermaid
flowchart TD
    A["Identify every internal void and its function"] --> B["Choose cleaning method and cleaning orientation"]
    B --> C["Find local minima (drain) and local maxima (vent) in that orientation"]
    C --> D["Place drain and vent ports at each, away from critical faces"]
    D --> E["Size ports: flow estimate, counter-current check, tool access"]
    E --> F["Shape internals: sloped floors, blended corners, no inverted pockets"]
    F --> G["Check printability: port crown shape, boundary bias, stress concentration"]
    G --> H{"Every sub-volume has a path out and an air path in?"}
    H -- "No" --> I["Add ports, enlarge passages, remove dead ends, change orientation"]
    I --> C
    H -- "Yes" --> J["Plan closure of ports and any finishing allowance"]
    J --> K["Cleaning trial on representative parts"]
    K --> L["Verify: weight, CT, borescope, flow or rinse test"]
    L --> M{"Meets residue and time limits?"}
    M -- "No" --> I
    M -- "Yes" --> N["Freeze port sizes, cleaning procedure, and acceptance criteria"]
```

#### Screening Example

A rule checker flags cavities that violate basic evacuation rules. The thresholds are placeholders to be replaced with values from cleaning trials.

**Example**

```python
D_MIN = 3.0        # mm, minimum port diameter (illustrative)
MIN_PORTS = 2      # one drain and one vent at least

cavities = [
    # name, volume cm3, port diameters mm, drain at low point, vent at high point
    ("bracket void",    12.0, [4.0, 3.0], True,  True),
    ("manifold plenum", 64.0, [2.0],      True,  False),
    ("sealed damper",   30.0, [],         False, False),
    ("lattice core",    80.0, [5.0, 5.0], True,  False),
]

for name, vol, ports, low, high in cavities:
    msgs = []
    if not ports:
        msgs.append("sealed: no ports")
    else:
        if len(ports) < MIN_PORTS:
            msgs.append(f"{len(ports)} port(s) < {MIN_PORTS}")
        if min(ports) < D_MIN:
            msgs.append(f"min port {min(ports)} mm < {D_MIN} mm")
        if not low:
            msgs.append("no low-point drain")
        if not high:
            msgs.append("no high-point vent")
    status = "FAIL" if msgs else "PASS"
    tail = ("  " + "; ".join(msgs)) if msgs else ""
    print(f"{name:<16}{vol:>6.1f} cm3  {status}{tail}")
```

**Output**

```text
bracket void      12.0 cm3  PASS
manifold plenum   64.0 cm3  FAIL  1 port(s) < 2; min port 2.0 mm < 3.0 mm; no high-point vent
sealed damper     30.0 cm3  FAIL  sealed: no ports
lattice core      80.0 cm3  FAIL  no high-point vent
```

The checker cannot detect geometry-driven traps such as an inverted pocket, so it supplements a geometric analysis of local minima and maxima and does not replace it.

### Worked Scenarios

| Part | Evacuation Challenge | Design Response |
| --- | --- | --- |
| **Hollowed metal bracket (laser PBF)** | Mass-saving cavity holds hundreds of grams of powder | Two ports of at least 3 mm at opposite ends, sloped floor, threaded plugs |
| **Conformal-cooled insert** | Long, curved coolant passages retain powder | Straight-line access at both ends, generous bends, flush inlet and outlet |
| **Lattice-filled housing** | Powder must pass through the lattice | Opening check $w_{open}$, weep holes spread across the shell |
| **Hollow resin investment-casting pattern** | Uncured resin trapped in a closed shell | Paired drain and vent holes at opposite corners, warm wash, plug after cleaning |
| **PA12 enclosure with hollow ribs** | Cohesive powder packs into hollow ribs | Escape holes of several millimeters per rib, no sealed voids |
| **Soluble-supported jetted assembly** | Slow dissolution through small gaps | Widen gaps and add flow-through openings for agitated bath |

### Common Pitfalls

- **A single port.** One opening cannot pass material and air at once below the counter-current limit, so use a separate drain and vent.
- **A port that is too small.** Granular flow and viscous drainage fall steeply with diameter, and boundary bias closes small ports further.
- **Flat floors and inverted pockets.** They hold material that the port cannot reach, so slope floors and remove bowl shapes.
- **Sealed voids by default.** They trap material, cannot be verified, and respond unpredictably to heat.
- **Ignoring the cleaning orientation.** Drain and vent positions are only correct for a defined orientation.
- **Port in a high-stress region.** A hole raises local stress to about three times nominal, so move it or reinforce it.
- **No plan to close the port.** Closure needs stock, a seat, and a finishing step, and the closure can leak.
- **Relying on a free-flowing powder model.** Beverloo-type estimates overpredict flow for cohesive powders, so confirm with cleaning trials.
- **Skipping verification.** A visually clean exterior says nothing about the interior, so weigh, scan, or flow-test.
- **Neglecting handling safety.** Reactive powders and flammable solvents need controlled cleaning procedures.

**Conclusion**

Powder and resin evacuation features turn a printable void into a usable one. They provide a path out for loose powder, resin, solvent, and support, and a path in for air. Granular flow depends steeply on the opening relative to particle size, liquid drainage depends on viscosity, capillary retention, and the counter-current limit that requires separate drain and vent ports, and both depend on geometry inside the void. Sloped floors, blended corners, and the absence of inverted pockets decide whether material actually reaches the ports. Sealed voids add mass, resist verification, and respond unpredictably to heating. A reliable design therefore places a drain and vent at every local minimum and maximum of the chosen cleaning orientation, sizes ports from flow estimates and cleaning trials, plans how ports will be closed, and verifies cleanliness by weighing, scanning, and flow or rinse testing, with every threshold recorded for the machine, powder or resin, and cleaning method on which it was proven.

**Related Topics**

- Holes, channels, and internal cavities in additive manufacturing
- Overhang angles and self-supporting geometry for port and roof shapes
- Support structure design, removal, and soluble support systems
- Powder handling, recycling, and reactive-material safety
- Lattice and TPMS design with cleanability constraints
- Post-build cleaning, washing, and post-cure for photopolymer parts
- CT inspection and cleanliness verification of internal features
- Design of closures, plugs, and sealing of printed ports