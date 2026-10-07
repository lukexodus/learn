## Adhesive and Sealant Dispensing Systems


### Overview

An adhesive and sealant dispensing system meters a viscous, often reactive material from a supply container, conveys it through hoses and valves, and deposits it on a substrate as a bead, dot, film, or fill. Deposits must have the correct volume, position, and cross-section, and be placed within the material's working time. The end-effector is usually a valve-and-nozzle assembly on a robot or gantry. Behind it sit a metering unit, a supply, conditioning hardware (heating, degassing, filtration), and a controller that synchronizes material flow with tool motion.

Typical applications include:

- **Bonding:** structural adhesives for body panels, glazing, electronics housings, and composite assemblies.
- **Sealing:** seam sealers, gaskets formed in place, and sealant on fasteners and joints.
- **Potting and gap filling:** electronics encapsulation and thermal interface materials.
- **Dot and micro-deposition:** anaerobic adhesives, conductive pastes, and jetted adhesive dots.

The main engineering concerns are:

- **Rheology:** how the material's flow depends on shear rate and temperature.
- **Metering accuracy:** how well delivered volume matches the commanded volume.
- **Flow-to-motion synchronization:** keeping bead size constant as robot speed changes.
- **Start/stop behavior:** controlling latency, tail, drool, and stringing.
- **Material conditioning and cure management:** pot life, open time, skin time, and bubble control.

### Material Classes

| Class | Cure or set mechanism | Dispensing notes |
| --- | --- | --- |
| 1K moisture-cure (silicone, MS polymer, polyurethane) | Reacts with ambient humidity | Skin forms at the nozzle if idle; keep sealed from air, purge, or use a dry-air blanket |
| 1K heat-cure epoxy | Oven cure | High viscosity, often abrasive fillers; may be warmed; wear on valves and nozzles |
| 2K epoxy, polyurethane, acrylic, silicone | Components react after mixing | Ratio control, mixer residence time, and pot life drive design |
| UV or light-cure acrylic | Light exposure | Low-to-medium viscosity; shadowed areas and tubing opacity matter |
| Anaerobic | Cures without oxygen between metal surfaces | Low viscosity; small dots; oxygen-permeable tubing |
| Hot melt (EVA, polyolefin, reactive polyurethane) | Cools and solidifies, reactive grades also moisture-cure | Heated tank, hose, valve, and nozzle; open time is short; reactive grades are moisture-sensitive |
| Pressure-sensitive and solvent-borne adhesives | Solvent flash-off or tack | Often sprayed or rolled; ventilation and flammability controls apply |
| Butyl, plastisol, and sound-deadening pastes | Heat or physical set | Very high viscosity; drum pumps and high-pressure lines |
| Cure-in-place or formed-in-place gasket | Cures on the part | Bead placement accuracy and closed-loop bead shape matter |

### Rheology and Flow Fundamentals

#### Bead Geometry and Mass Balance

A deposited bead is often approximated as a semi-ellipse of width $w$ and height $h$:

$$A_b = \frac{\pi w h}{4}$$

To keep the cross-section constant, the volumetric flow must match the bead area times the tool travel speed $v$ (incompressible material, no leakage):

$$Q = A_b\,v$$

Because $Q$ is proportional to $v$, any speed change from corner slow-down, acceleration, or path blending must be matched by a proportional change in material flow.

#### Shear-Thinning Flow

Most adhesives and sealants are shear-thinning. A power-law model describes apparent viscosity $\eta$ as a function of shear rate $\dot\gamma$:

$$\eta = K\,\dot\gamma^{\,n-1}$$

where $K$ is the consistency index (Pa·s$^n$) and $n$ is the flow index ($n<1$ for shear-thinning, $n=1$ for Newtonian). Many materials also show a yield stress, thixotropy (viscosity that recovers over time after shear), and strong temperature dependence. The power law is an approximation valid over a limited shear-rate range, so measured rheology should be checked against the operating range [model simplification].

#### Pressure Drop in a Round Line

For fully developed laminar flow of a power-law fluid in a tube of radius $R$ and length $L$, the wall shear rate and pressure drop are:

$$\dot\gamma_w = \frac{3n+1}{n}\,\frac{Q}{\pi R^3}$$



$$\Delta P = \frac{2KL}{R}\left(\frac{3n+1}{n}\,\frac{Q}{\pi R^3}\right)^{n}$$

For $n=1$ this reduces to the Hagen-Poiseuille result $\Delta P = 8\eta L Q/(\pi R^4)$. Two consequences follow:

- Pressure drop scales as $Q^n$, so it is sub-linear in flow for shear-thinning materials.
- Pressure drop scales as $R^{-(3n+1)}$, so reducing a nozzle or hose bore sharply raises the required pressure.

Entrance effects, fittings, valves, and static mixers add pressure drop beyond this straight-tube estimate, so measured values should be used for final sizing.

#### Pressure-Controlled Flow Mapping

In a time-pressure system the controller sets pressure, not flow. If the line resistance follows the power law, the pressure needed for a flow ratio is:

$$\frac{P}{P_{ref}} = \left(\frac{v}{v_{ref}}\right)^{n}$$

A controller that scales pressure linearly with speed would under-deliver flow in slow zones for $n<1$.

#### Compressibility and Compliance

Material compressibility, hose expansion, and entrained air store volume when a line is pressurized and release it when pressure drops. The extra volume released is:

$$\Delta V = \frac{V_{line}\,\Delta P}{K_{eff}}$$

For a liquid containing a small volume fraction $\phi$ of gas, the effective bulk modulus is approximately:

$$\frac{1}{K_{eff}} = \frac{1-\phi}{K_{l}} + \frac{\phi}{K_{g}}$$

where $K_l$ is the liquid bulk modulus and $K_g\approx p_{abs}$ for isothermal gas. Even about 1 % entrained air can reduce $K_{eff}$ by more than an order of magnitude, which is why degassing and bleeding matter.

### System Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Robot-Mounted Adhesive Dispensing System (svg_diagram)</title>
<rect x="0" y="0" width="700" height="390" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">Robot-Mounted Adhesive Dispensing System (svg_diagram)</text>

<text x="20" y="44" font-size="12" fill="`#263238`">Pressurizing air or drive</text>

<line x1="85" y1="52" x2="85" y2="82" stroke="`#546e7a`" stroke-width="2" />

<polygon points="85,90 80,80 90,80" fill="`#546e7a`" />

<rect x="30" y="90" width="110" height="140" fill="#eceff1" stroke="#37474f" />
<rect x="40" y="130" width="90" height="10" fill="#90a4ae" stroke="#37474f" />
<rect x="40" y="140" width="90" height="80" fill="#ffe0b2" />
<text x="85" y="250" text-anchor="middle" font-size="12" fill="#263238">Material supply</text>
<text x="85" y="266" text-anchor="middle" font-size="12" fill="#263238">(cartridge or pail)</text>
<line x1="140" y1="172" x2="170" y2="172" stroke="#78909c" stroke-width="6" />
<rect x="170" y="135" width="150" height="75" fill="#cfd8dc" stroke="#37474f" />
<text x="245" y="160" text-anchor="middle" font-size="12" fill="#263238">Metering unit</text>
<text x="245" y="178" text-anchor="middle" font-size="12" fill="#263238">(pressure regulator,</text>
<text x="245" y="194" text-anchor="middle" font-size="12" fill="#263238">piston, or gear pump)</text>
<line x1="320" y1="172" x2="395" y2="172" stroke="#78909c" stroke-width="6" />
<text x="357" y="160" text-anchor="middle" font-size="12" fill="#263238">Rated hose</text>
<rect x="395" y="50" width="110" height="26" fill="#b0bec5" stroke="#37474f" />
<text x="450" y="67" text-anchor="middle" font-size="12" fill="#263238">Robot flange</text>
<rect x="435" y="76" width="30" height="44" fill="#90a4ae" stroke="#37474f" />
<rect x="395" y="120" width="110" height="95" fill="#cfd8dc" stroke="#37474f" />
<text x="450" y="145" text-anchor="middle" font-size="12" fill="#263238">Dispense valve</text>
<rect x="447" y="155" width="6" height="45" fill="#455a64" />
<polygon points="435,215 465,215 456,268 444,268" fill="#90a4ae" stroke="#37474f" />
<text x="475" y="240" font-size="12" fill="#263238">Nozzle</text>
<rect x="250" y="290" width="330" height="26" fill="#bcaaa4" stroke="#4e342e" />
<text x="262" y="307" font-size="12" fill="#3e2723">Substrate (part)</text>
<rect x="300" y="281" width="150" height="9" rx="4" fill="#ffb74d" stroke="#e65100" />
<text x="300" y="274" font-size="12" fill="#263238">Dispensed bead</text>
<line x1="320" y1="240" x2="385" y2="240" stroke="#1565c0" stroke-width="2" />
<polygon points="395,240 385,235 385,245" fill="#1565c0" />
<text x="322" y="230" font-size="12" fill="#1565c0">Travel</text>
<line x1="480" y1="268" x2="480" y2="290" stroke="#d32f2f" stroke-width="2" />
<line x1="473" y1="268" x2="487" y2="268" stroke="#d32f2f" stroke-width="2" />
<line x1="473" y1="290" x2="487" y2="290" stroke="#d32f2f" stroke-width="2" />
<text x="492" y="283" font-size="12" fill="#d32f2f">Standoff</text>
<rect x="545" y="50" width="140" height="36" fill="#eceff1" stroke="#37474f" />
<text x="615" y="73" text-anchor="middle" font-size="12" fill="#263238">Robot controller</text>
<line x1="545" y1="63" x2="505" y2="63" stroke="#0277bd" stroke-dasharray="4 3" />
<line x1="615" y1="86" x2="615" y2="102" stroke="#0277bd" stroke-width="2" />
<polygon points="615,110 610,100 620,100" fill="#0277bd" />
<rect x="545" y="110" width="140" height="70" fill="#e1f5fe" stroke="#0277bd" />
<text x="615" y="138" text-anchor="middle" font-size="12" fill="#263238">Dispense controller</text>
<text x="615" y="156" text-anchor="middle" font-size="12" fill="#263238">(flow, timing, I/O)</text>
<line x1="545" y1="150" x2="505" y2="150" stroke="#0277bd" stroke-dasharray="4 3" />
<text x="615" y="200" text-anchor="middle" font-size="11" fill="#263238">Valve trigger and</text>
<text x="615" y="214" text-anchor="middle" font-size="11" fill="#263238">speed-synced flow command</text>

<text x="350" y="345" text-anchor="middle" font-size="12" fill="`#263238`">Flow command follows robot TCP speed so the bead cross-section stays constant</text>

<text x="350" y="363" text-anchor="middle" font-size="12" fill="`#263238`">The valve sits close to the nozzle to limit compliance, drool, and tail</text>

</svg>

### System Architecture

```mermaid
flowchart LR
    A["Material supply: cartridge, pail, or drum"] --> B["Conditioning: degas, heat, filter"]
    B --> C["Metering: pressure, piston, auger, or gear pump"]
    C --> D["Mixer for 2K materials"]
    D --> E["Hose and swivel"]
    E --> F["Dispense valve"]
    F --> G["Nozzle"]
    G --> H["Bead on substrate"]
    H --> I["Sensors: pressure, flow, bead vision"]
    I --> J["Dispense controller"]
    K["Robot controller: TCP speed and position"] --> J
    J --> C
    J --> F
```

For 1K materials the mixer stage is absent. For 2K materials, mixing may happen at the pump outlet (a long hose then carries mixed material, which shortens the available pot life) or at the valve (shortest mixed-material path, but heavier tooling).

### Core Components

#### Supply and Conditioning

- **Cartridges and syringes:** pressurized by air or driven by a piston. Easy to change but limited in volume.
- **Pails and drums:** a follower plate (ram) pushes material from the surface toward a pump inlet, preventing air entrainment and pump starvation. Common for high-viscosity sealants and hot melt.
- **Degassing:** vacuum degassing or defoaming before use removes entrained air.
- **Heating:** warm materials flow more easily and give more consistent viscosity. Heated tanks, hoses, valves, and nozzles are standard for hot melt, and temperature setpoints must respect the material's limits.
- **Filtration:** inline screens protect valves and small nozzles from skin fragments and contamination, but add pressure drop.

#### Metering Technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Time-pressure | Regulated pressure acts for a set time | Simple, low cost | Output depends on viscosity, temperature, and fill level; compliance causes lag |
| Piston or syringe positive displacement | A piston displaces a measured volume per stroke | Repeatable volume, good for dots and short beads | Refill cycle; check valves wear |
| Auger or screw valve | A rotating screw feeds material through the nozzle | Fine volumetric control, good for pastes and filled materials | Wear with abrasive fillers; shear heating |
| Progressive cavity pump | A rotor in a stator moves material in sealed cavities | Continuous, pulse-low flow, tolerates viscous or filled materials | Stator wear; cleaning |
| Gear pump | Meshing gears move a fixed volume per revolution | Smooth continuous flow, good for ratio and flow control | Wear with abrasive fillers; shear-sensitive materials |
| Dosing cylinder pairs | Two piston cylinders dispense in fixed ratio | Good 2K ratio accuracy | Mechanical complexity; cleaning |
| Jetting valve | A tappet or piezo actuator ejects discrete droplets | Non-contact, very small volumes, high speed | Material compatibility range; tuning of waveform |
| Drum pump with closed-loop flow | Pump speed is controlled from flow-meter feedback | Constant bead despite viscosity drift | Added instrumentation and cost |

Positive-displacement piston output is the swept volume per unit time:

$$Q = \frac{\pi}{4}\,d_p^{2}\,v_p$$

with $d_p$ the piston diameter and $v_p$ the piston speed.

#### Dispense Valves

| Valve | Operation | Typical use |
| --- | --- | --- |
| Pneumatic needle valve | A needle lifts off a seat | General beads and dots; good shutoff |
| Pinch valve | A tube is squeezed closed | Abrasive, corrosive, or reactive materials; easy to replace tube |
| Diaphragm valve | A diaphragm seals the flow path | Low-shear and clean applications |
| Spool or poppet valve | Spool moves to open or close the port | High-pressure sealants and high-viscosity materials |
| Rotary auger valve | Screw plus shutoff | Pastes, thermal compounds, potting |
| Jet valve | High-speed tappet or piezo | Fine dot patterns and non-contact placement |

Valve placement matters. Mounting the valve at the nozzle limits the volume of compressible material downstream, which reduces tail and drool.

#### Nozzles

| Type | Description | Typical use |
| --- | --- | --- |
| Straight or tapered needle | Round orifice | Dots and round beads |
| Flat or fan nozzle | Slotted orifice | Wide, thin beads |
| V-notch nozzle | Notch cut in the tip | Seam and corner sealing, triangular bead |
| Multi-hole nozzle | Several orifices | Parallel beads or distributed deposition |
| Swirl or spray cap | Air-assisted spiral or fine spray | Coverage on large surfaces with low material use |
| Mixer tip | Static mixer element housing | 2K mixing at the point of use |

Nozzle selection depends on the bead shape needed and the material's behavior. Gap fill requires round or rectangular beads, while sealing along an edge may use a profile that matches the joint. Orifice diameter, nozzle length, and material rheology jointly determine pressure demand, and orifice wear changes bead size over time.

#### Mixers (2K)

- **Static mixers:** helical or plate elements split and recombine the stream. In ideal laminar mixing, each element doubles the number of layers (striations), so $N$ elements give about $2^N$ layers [ideal; real performance depends on viscosity ratio and geometry]. Element count and mixer volume are selected by the supplier.
- **Dynamic mixers:** a rotating element mixes components actively, handling difficult viscosity ratios.
- **Mixer residence time:** the mixer volume divided by flow must be well below the material's pot life, and idle periods longer than pot life require purging or a mixer change.
- **Ratio control:** for volumetric ratio $V_B/V_A$, the mass ratio is

$$\frac{m_B}{m_A} = \frac{\rho_B\,V_B}{\rho_A\,V_A}$$

and ratio tolerance is defined by the material supplier.

#### Hoses and Fittings

Hoses must be rated for the maximum system pressure with a safety margin, be chemically compatible with the material, and be flexible enough for the application. Heated hoses maintain temperature, and swivels at moving joints need rated pressure and sealing. A larger bore reduces pressure drop but increases dwell time, material volume, and compliance.

### Deposition Patterns

| Pattern | Description | Key controls |
| --- | --- | --- |
| Continuous bead | Constant cross-section along a path | Flow-speed synchronization, standoff, corner strategy |
| Dots | Discrete volumes | Valve timing, volume per shot, nozzle height |
| Swirl or spiral | Spiral deposit for coverage | Air flow and nozzle geometry |
| Film or ribbon | Wide flat coating | Slot nozzle, gap, and speed |
| Gap fill or potting | Fills a cavity | Fill rate, air release, and flow front control |
| Jetted dots | Non-contact droplets | Waveform, temperature, and frequency |
| Overlap seam | Bead starts and ends overlap | Start/stop timing and compliance control |

A common standoff for round beads is on the order of 0.5 to 1 nozzle diameter [rule of thumb; follow the material and nozzle supplier's guidance].

### Process Control

#### Flow-Speed Synchronization

The dispense controller reads the robot's TCP speed (or a speed command) and adjusts flow in real time. With a positive-displacement pump the command is proportional to speed. With time-pressure, the pressure needs to follow the power-law mapping given earlier, ideally with pressure feedback. Closed-loop systems add a flow meter or pressure transducer, and the controller trims the setpoint to compensate for viscosity drift.

#### Start/Stop Behavior

Latencies at valve opening and closing produce thin starts, thick ends, strings, and drool. Common countermeasures:

- **Lead time:** open the valve slightly before motion begins, or start motion after a short pre-flow dwell.
- **Look-ahead closing:** close the valve before the path end by a distance of $s = v\,t_{close}$, where $t_{close}$ is the measured closing latency.
- **Suck-back:** a small piston retraction draws material back from the nozzle tip.
- **Nozzle wipe or cleaning:** removes skin or residue between cycles.
- **Valve close to nozzle:** reduces compressible volume.

#### Bead Quality and Inspection

- **Presence and continuity:** vision or optical sensors verify that a bead exists along the full path.
- **Cross-section:** laser profilers measure bead width and height.
- **Position:** camera-based tracking checks bead placement relative to the part.
- **Process monitoring:** pressure, flow, motor torque, and temperature signals flag clogs, empty containers, and air in the line.

### Dispense Cycle

```mermaid
flowchart TD
    A["Check pot life and purge if needed"] --> B["Move to start point at approach height"]
    B --> C["Lower to standoff height"]
    C --> D["Pressurize and open valve with lead time"]
    D --> E["Short pre-flow dwell"]
    E --> F["Traverse path with flow synchronized to speed"]
    F --> G{"Tight corner ahead?"}
    G -->|"Yes"| H["Reduce speed and flow together"]
    G -->|"No"| I["Continue along path"]
    H --> I
    I --> J{"Close point reached?"}
    J -->|"No"| F
    J -->|"Yes"| K["Close valve with look-ahead distance"]
    K --> L["Suck-back and retract"]
    L --> M["Inspect bead"]
    M --> N{"Idle time longer than pot life?"}
    N -->|"Yes"| A
    N -->|"No"| O["Next part"]
```

### Robot Integration

#### Tool Center Point and Orientation

A **tool center point (TCP)** is the reference point on the tool whose position the robot controller tracks. For a dispenser it is normally placed at the nozzle tip, with the tool Z axis along the nozzle axis. Programmed points then correspond to the nozzle tip, and standoff is an offset along tool Z. Accurate TCP calibration is essential because a small error moves the bead off the joint. Many systems calibrate with a nozzle-position sensor (optical or contact) that re-measures the tip after each nozzle change.

#### Practical Considerations

- **Perpendicular orientation:** keep the nozzle normal to the surface for symmetric beads, or tilt deliberately for corner and edge sealing.
- **Hose and cable routing:** use a dress pack or a hollow wrist with minimum bend radius respected. A stiff, heated hose can push the wrist, so route it to limit tension.
- **Weight and moment:** valve, heated body, and attached lines load the wrist. Mount the valve close to the flange to reduce the moment.
- **Speed and acceleration:** a bead is only as constant as the speed profile, so limit acceleration near sealing paths and use constant-speed path segments where possible.
- **Part variation:** use vision or touch sensing to find part position and compensate path offsets, and use compliant mounts or collision protection near fixtures.
- **Purge and wipe station:** place a station within robot reach for nozzle purge, wipe, and skin removal.
- **Tool change:** quick-change fittings with self-sealing couplings reduce downtime for cartridge or nozzle swaps.
- **Cure timing:** the assembly step should follow within the material's open time. Schedule robot and conveyor timing accordingly.
- **Path accuracy:** articulated robots generally have lower absolute accuracy than gantries. Use calibration and vision correction for tight bead tolerances.

**Example**

The following pseudocode uses a hypothetical API to show speed-synchronized dispensing with look-ahead valve closing:

```python
def dispense_bead(robot, disp, path, p):
    robot.move_to(path.start, offset_z=p.approach_z)
    robot.move_to(path.start, offset_z=p.standoff_z, speed=p.approach_speed)

    disp.pressurize()
    # Close the valve early by the distance traveled during its closing latency
    close_at = path.length - p.valve_close_latency_s * p.end_speed
    robot.arm_distance_trigger(close_at, disp.valve_close)

    disp.valve_open()
    robot.dwell(p.preflow_s)                 # let the bead start before moving

    for seg in path.segments:
        v = p.speed_for(seg.curvature)       # slower in tight corners
        disp.set_flow(p.bead_area_mm2 * v)   # mm^3/s, proportional to speed
        robot.move_along(seg, speed=v)
        if not disp.pressure_in_window():
            robot.stop()
            disp.valve_close()
            raise RuntimeError("Pressure out of window")

    disp.suckback(p.suckback_mm3)
    robot.retract(p.approach_z)
    if not disp.inspect_bead():
        raise RuntimeError("Bead inspection failed")
```

### Worked Calculation

The following script estimates flow, pressure demand, consumption, and line compliance for an illustrative sealant bead. The material parameters are assumed values for demonstration and differ for real products.

```python
import math

# Inputs (illustrative; not a vendor rating)
w, h           = 4.0, 2.0         # mm, bead width and height (semi-elliptical section)
v_robot        = 200.0            # mm/s, TCP speed
v_corner       = 50.0             # mm/s, reduced speed in tight corners
d_noz, L_noz   = 2.0, 25.0        # mm, nozzle bore and length
d_hose, L_hose = 8.0, 1500.0      # mm, hose bore and length
K, n           = 150.0, 0.4       # power-law consistency (Pa*s^n) and index
rho            = 1250.0           # kg/m^3, material density
path_mm        = 600.0            # mm, bead length per part
cart_mL        = 310.0            # mL, cartridge size
usable         = 0.95             # usable fraction of the cartridge
t_close        = 0.015            # s, valve closing latency
K_liq          = 1000e6           # Pa, bulk modulus of bubble-free material (assumed)
air_frac       = 0.01             # volume fraction of entrained air (assumed)
p_atm          = 101325.0         # Pa

def row(label, value):
    print(f"{label:<33}{value}")

def line_dp(Q, d_mm, L_mm):
    """Fully developed laminar power-law flow in a round tube."""
    R = d_mm / 2 * 1e-3
    L = L_mm * 1e-3
    gamma_w = (3 * n + 1) / n * Q / (math.pi * R**3)   # wall shear rate, 1/s
    tau_w = K * gamma_w**n                              # wall shear stress, Pa
    return 2 * tau_w * L / R, gamma_w, tau_w

# Bead and flow
A_bead = math.pi * w * h / 4                      # mm^2
Q_mm3  = A_bead * v_robot                         # mm^3/s
Q      = Q_mm3 * 1e-9                             # m^3/s
v_noz  = Q_mm3 / (math.pi / 4 * d_noz**2)         # mm/s

# Pressure drop
dp_noz,  g_noz,  t_noz  = line_dp(Q, d_noz, L_noz)
dp_hose, g_hose, t_hose = line_dp(Q, d_hose, L_hose)
dp_tot    = dp_noz + dp_hose
dp_corner = dp_tot * (v_corner / v_robot) ** n

# Consumption
V_part_mL = A_bead * path_mm / 1000
m_part_g  = V_part_mL * rho / 1000
t_part    = path_mm / v_robot
parts     = int(cart_mL * usable // V_part_mL)
s_lead    = v_robot * t_close

# Line compliance (line treated as uniformly at supply pressure: upper bound)
V_line   = math.pi / 4 * d_hose**2 * L_hose       # mm^3
dV_clean = V_line * dp_tot / K_liq
p_abs    = dp_tot + p_atm
K_mix    = 1 / ((1 - air_frac) / K_liq + air_frac / p_abs)
dV_air   = V_line * dp_tot / K_mix

row("Bead cross-section:", f"{A_bead:.3f} mm^2")
row("Required flow:", f"{Q_mm3:.1f} mm^3/s ({Q_mm3*0.06:.2f} mL/min)")
row("Mean velocity in nozzle:", f"{v_noz:.1f} mm/s")
row("Nozzle wall shear rate:", f"{g_noz:.0f} 1/s")
row("Nozzle apparent viscosity:", f"{t_noz/g_noz:.2f} Pa*s")
row("Hose wall shear rate:", f"{g_hose:.1f} 1/s")
row("Hose apparent viscosity:", f"{t_hose/g_hose:.2f} Pa*s")
row("Pressure drop, nozzle:", f"{dp_noz/1e5:.2f} bar")
row("Pressure drop, hose:", f"{dp_hose/1e5:.2f} bar")
row("Total pressure drop:", f"{dp_tot/1e5:.2f} bar")
row("Pressure at 50 mm/s corner:", f"{dp_corner/1e5:.2f} bar")
row("Bead volume per part:", f"{V_part_mL:.3f} mL ({m_part_g:.3f} g)")
row("Bead time per part:", f"{t_part:.2f} s")
row("Parts per cartridge:", f"{parts}")
row("Valve close lead distance:", f"{s_lead:.1f} mm")
row("Line volume:", f"{V_line/1000:.2f} mL")
row("Extra volume, bubble-free:", f"{dV_clean:.1f} mm^3 ({dV_clean/A_bead:.1f} mm of bead, {dV_clean/Q_mm3:.3f} s)")
row("Effective bulk modulus (1% air):", f"{K_mix/1e6:.1f} MPa")
row("Extra volume, 1% air:", f"{dV_air:.1f} mm^3 ({dV_air/A_bead:.1f} mm of bead, {dV_air/Q_mm3:.3f} s)")
```

**Output**

```plaintext
Bead cross-section:              6.283 mm^2
Required flow:                   1256.6 mm^3/s (75.40 mL/min)
Mean velocity in nozzle:         400.0 mm/s
Nozzle wall shear rate:          2200 1/s
Nozzle apparent viscosity:       1.48 Pa*s
Hose wall shear rate:            34.4 1/s
Hose apparent viscosity:         17.96 Pa*s
Pressure drop, nozzle:           1.63 bar
Pressure drop, hose:             4.63 bar
Total pressure drop:             6.26 bar
Pressure at 50 mm/s corner:      3.60 bar
Bead volume per part:            3.770 mL (4.712 g)
Bead time per part:              3.00 s
Parts per cartridge:             78
Valve close lead distance:       3.0 mm
Line volume:                     75.40 mL
Extra volume, bubble-free:       47.2 mm^3 (7.5 mm of bead, 0.038 s)
Effective bulk modulus (1% air): 67.8 MPa
Extra volume, 1% air:            695.7 mm^3 (110.7 mm of bead, 0.554 s)
```

Interpretation:

- The apparent viscosity is about 12 times lower in the nozzle than in the hose because of shear thinning. Using the low-shear viscosity to size the nozzle would badly overestimate pressure, and using the nozzle value for the hose would underestimate it.
- The hose accounts for about three quarters of the pressure drop despite its low shear rate, because of its length. Shortening the hose or placing the metering unit closer to the tool reduces pressure demand and compliance.
- Pressure scales as $R^{-(3n+1)}$, so halving the nozzle bore would raise the nozzle pressure drop by roughly $2^{2.2}\approx 4.6$ times for this material.
- Cutting speed to a quarter requires only about 58 % of the pressure, because $0.25^{0.4}\approx 0.574$. A controller that scaled pressure linearly with speed would drop the pressure to 25 %, which gives roughly $0.25^{1/0.4}\approx 3\%$ of nominal flow, so the bead would starve in the corner.
- A valve closing latency of 15 ms at 200 mm/s corresponds to 3 mm of travel, so the close command must lead the path end by about that distance.
- With bubble-free material, line decompression releases a modest extra volume. With 1 % entrained air, the effective modulus drops by a factor of roughly 15 and the released volume rises by the same factor. This is why degassing, bleeding, and valve-at-nozzle mounting matter. The estimate treats the whole line as being at supply pressure and ignores hose-wall expansion, so it is an order-of-magnitude guide [Inference].

### Cure, Open Time, and Pot Life

- **Pot life:** for 2K materials, the time after mixing during which the material remains workable. Mixer residence time $t_{res}=V_{mixer}/Q$ must be a small fraction of it, and idle time beyond pot life requires a purge or mixer change.
- **Skin time and open time:** for 1K moisture-cure and hot-melt materials, the time before the surface skins or solidifies. The assembly step must be completed within this window.
- **Cure schedule:** oven, UV, or ambient cure profiles are set by the material supplier, and fixture time should be planned into the cell.
- **Surface preparation:** cleaning, abrasion, or primer steps strongly affect adhesion and are normally defined with the adhesive supplier.
- **Environmental control:** temperature and humidity change viscosity and cure rate, so cells often control or monitor ambient conditions.

### Maintenance

| Item | Action | Trigger |
| --- | --- | --- |
| Nozzle | Replace or clean | Wear, partial clog, bead shape drift |
| Static mixer | Replace | End of shift, idle beyond pot life, pressure rise |
| Valve seat, needle, and seals | Inspect and replace | Leaks, drool, slow shutoff |
| Hoses and fittings | Inspect for wear, leaks, kinks | Scheduled interval or pressure alarms |
| Filters and screens | Clean or replace | Rising pressure or flow loss |
| Pump wear parts (stators, gears, check valves) | Replace | Falling output, ratio drift, leakage |
| Heaters and temperature sensors | Verify calibration | Viscosity drift or alarms |
| Pressure transducers and flow meters | Calibrate | Scheduled interval |
| Purge and wipe station | Empty waste and clean | Per shift or per cycle count |

Practices:

- Relieve line pressure before any disassembly, and use rated fittings and tubing.
- Flush with compatible cleaning agent when switching materials, and avoid mixing incompatible chemistries in a shared line.
- Record changes of nozzle, mixer, and cartridge to correlate with quality events.
- Use dry caps or non-contaminating storage for idle nozzles.

### Troubleshooting

| Symptom | Likely causes | Typical response |
| --- | --- | --- |
| Thin or missing bead start | Valve latency, insufficient pre-flow, compliance | Add pre-flow dwell or lead time, reduce line volume |
| Thick bead end or blob | Late valve close, tail from compression | Add close look-ahead, suck-back, shorten line, degas |
| Stringing or drool | Material tack, no suck-back, worn valve | Tune suck-back, clean tip, replace seat, adjust nozzle height |
| Bead size varies with speed | Flow not synchronized | Scale flow to speed, correct pressure-flow mapping |
| Bead size drifts through a shift | Temperature or viscosity change, nozzle wear, container emptying | Add temperature control, closed-loop flow, replace nozzle |
| Air voids or sputtering | Entrained air, empty container | Degas, bleed line, check follower plate and level sensor |
| Nozzle clogging | Skin, cured material, contamination | Purge, wipe, change mixer or nozzle, filter |
| Ratio drift in 2K | Pump wear, check-valve leak, one component empty | Calibrate ratio, replace parts, check supply |
| Material cures in mixer | Idle longer than pot life | Purge schedule, replace mixer |
| Bead misplaced | TCP error, part variation | Recalibrate TCP, add vision correction |
| High pressure alarm | Clogged nozzle or filter, cold material | Clean, warm material, check bore and filters |
| Leakage at fittings | Worn seals or wrong fitting | Depressurize and replace |

### Safety

- **Pressurized systems:** hoses and fittings store energy. Relieve pressure before servicing, use rated components, and avoid skin contact with high-pressure leaks, which can inject material into tissue.
- **Chemical exposure:** many adhesives contain sensitizers or irritants. Isocyanates in polyurethanes, amines in epoxy hardeners, and acrylic monomers all require appropriate gloves, eye protection, and ventilation. Follow the safety data sheet.
- **Hot surfaces and hot melt:** heated hoses, tanks, and nozzles cause burns. Reactive hot melt can release hazardous fumes when overheated.
- **UV and light-cure:** UV sources can injure eyes and skin, so use shielding and interlocks.
- **Solvents and flammables:** ventilation, ignition control, and area classification may apply [check local regulations and applicable explosive-atmosphere directives].
- **Robot cell safety:** apply risk assessment per ISO 12100 and robot-cell requirements from ISO 10218 [check current editions].
- **Cleanup and disposal:** uncured material, solvents, and mixers follow local waste rules.

### Selection Guidance

| Application | Suggested approach |
| --- | --- |
| Small dots of low-viscosity adhesive | Jetting valve or piston dosing valve |
| Beads of medium-viscosity 1K sealant | Needle valve with positive-displacement or closed-loop pressure control |
| High-viscosity sealant from drums | Ram pump with heated hose and spool valve |
| Filled or abrasive pastes | Auger or progressive cavity with wear-resistant parts |
| 2K structural adhesive | Ratio-controlled dosing cylinders with static or dynamic mixer |
| Hot melt | Heated tank, hose, and valve with temperature monitoring |
| Cure-in-place gasket | Closed-loop flow, bead inspection, and precise path control |
| Wide coverage, thin film | Slot nozzle or swirl/spray applicator |
| Variable-speed contours | Flow command synchronized to TCP speed |
| High-mix production | Quick-change nozzles, programmable pressure and temperature, and automatic purge |

**Key Points**

- A dispensing system turns a robot path into a deposited bead, so the flow rate must equal bead cross-section times travel speed, and any speed change must be matched by a flow change.
- Adhesives and sealants are typically shear-thinning, so pressure drop follows a power law and nozzle size has a very strong influence on pressure demand.
- Time-pressure metering is simple but sensitive to viscosity and compliance. Positive-displacement and closed-loop flow control give better repeatability.
- The valve should sit close to the nozzle. Entrained air greatly increases compliance, so degassing and bleeding directly improve start/stop quality.
- Valve latency, pre-flow, look-ahead closing, and suck-back control the start and end of a bead.
- 2K materials add ratio control, mixer selection, and strict management of pot life and purge intervals.
- Robot integration needs a calibrated nozzle-tip TCP, careful hose routing, a purge station, and vision or sensor-based inspection.
- Material parameters, pressures, and times vary widely with product and temperature, so treat the figures here as starting points and validate with supplier data and test beads.

**Related Topics**

- Rheology measurement and viscosity modeling of adhesives
- Positive-displacement pumps and closed-loop flow control
- Jetting valves and non-contact dispensing
- Two-component metering, mixing, and ratio verification
- Hot-melt application systems
- Bead inspection with laser profiling and machine vision
- Nozzle design, wear, and calibration for robot TCP
- Cure technologies: UV, thermal, and moisture
- Spray and film coating applicators
- Surface preparation and treatment for bonding