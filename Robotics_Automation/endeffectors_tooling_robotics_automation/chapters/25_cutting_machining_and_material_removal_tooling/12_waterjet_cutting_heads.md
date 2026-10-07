## Waterjet Cutting Heads

### Overview

A waterjet cutting head is the end-effector assembly that converts high-pressure water, typically 276-620 MPa (40,000-90,000 psi), into a narrow, high-velocity jet that erodes material along a programmed path. It is a cold-cutting tool: it introduces little heat-affected zone, applies low side forces, and can cut metals, composites, stone, glass, ceramics, rubber, foam, food, and laminated stacks.

Two process families exist:

- **Pure waterjet (PWJ):** the jet is plain water through a small orifice. It suits soft or low-density materials such as foam, gaskets, rubber, insulation, paper, and food.
- **Abrasive waterjet (AWJ):** abrasive particles, usually garnet, are entrained into the water jet inside the head. This allows cutting of hard and thick materials such as steel, titanium, ceramics, and thick composites.

### Role as an End-Effector

The cutting head is a process tool carried by one of several motion platforms:

- **Gantry or XY table with Z axis:** the most common platform, using a fixed vertical head or a tilting head.
- **5-axis bridge or gantry:** adds A/B tilt axes so the jet axis can be oriented to compensate for taper or to cut bevels and 3D shapes.
- **Articulated robot:** a lightweight head, high-pressure tubing, and an abrasive feed line are mounted on the wrist flange, typically for trimming formed 3D parts such as automotive interior components, molded composites, and food portions.

From a controls perspective, the head exposes a small set of actuated interfaces: a water on/off valve, an abrasive metering valve, a pressure setpoint, and sensors for collision and standoff height.

### Operating Principles

#### Jet Formation

High-pressure water is accelerated through a precision orifice. Using Bernoulli's equation with empirical coefficients, the ideal jet velocity is:

$$v_j = C_v\sqrt{\frac{2P}{\rho}}$$

where $P$ is the supply pressure, $\rho$ is the water density (about 1000 kg/m³), and $C_v$ is a velocity coefficient (about 0.9-1.0, depending on orifice geometry). The volumetric flow rate through the orifice is:

$$Q = C_d A_o \sqrt{\frac{2P}{\rho}}$$

where $A_o$ is the orifice area and $C_d$ is a discharge coefficient (commonly about 0.6-0.7). The hydraulic power the pump must supply, and the kinetic power carried by the jet, are:

$$P_h = P\,Q \qquad\qquad P_j = \tfrac{1}{2}\,\dot{m}_w\,v_j^2$$

At 414 MPa (60,000 psi) the ideal jet speed is about 910 m/s, which is above Mach 2 in air.

#### Abrasive Entrainment

In an entrained abrasive head, the fast water jet passes through a mixing chamber and creates a vacuum (Venturi effect). Atmospheric pressure then pushes abrasive and air through a side port into the chamber. Momentum is transferred from the water to the particles as they travel down the focusing tube. An upper bound on the mixture velocity, assuming ideal momentum conservation and neglecting air and wall losses, is:

$$v_m = \frac{\dot{m}_w\,v_j}{\dot{m}_w + \dot{m}_a}$$

Real particle velocities are lower than this bound because of wall friction, incomplete mixing, and air drag [Inference; the exact ratio depends on head geometry and abrasive size].

#### Material Removal

In ductile materials, particles remove material by cutting and ploughing wear. In brittle materials such as glass, ceramics, and stone, removal is dominated by crack initiation and chipping. Kerf walls often show **striations**, which are wavy lines that become more pronounced toward the bottom of thick cuts as the jet loses energy and begins to lag behind the nozzle position.

### Anatomy of a Cutting Head

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 545" width="700" height="545" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Abrasive Waterjet Cutting Head Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="700" height="545" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">Abrasive Waterjet Cutting Head Cross-Section (svg_diagram)</text>
<rect x="330" y="50" width="40" height="55" fill="#cfd8dc" stroke="#37474f" />
<rect x="346" y="50" width="8" height="55" fill="#4fc3f7" />
<text x="20" y="72" font-size="12" fill="#263238">High-pressure water inlet</text>
<text x="20" y="88" font-size="12" fill="#263238">(about 40,000-90,000 psi)</text>
<line x1="200" y1="78" x2="330" y2="78" stroke="#546e7a" />
<rect x="300" y="105" width="100" height="75" fill="#b0bec5" stroke="#37474f" />
<rect x="346" y="105" width="8" height="75" fill="#4fc3f7" />
<rect x="341" y="118" width="18" height="28" fill="#455a64" />
<text x="420" y="138" font-size="12" fill="#263238">Pneumatic on/off valve</text>
<text x="420" y="154" font-size="12" fill="#263238">(needle and seat)</text>
<line x1="400" y1="142" x2="415" y2="142" stroke="#546e7a" />
<rect x="310" y="180" width="80" height="50" fill="#90a4ae" stroke="#37474f" />
<rect x="346" y="180" width="8" height="40" fill="#4fc3f7" />
<rect x="336" y="220" width="28" height="10" fill="#e57373" stroke="#b71c1c" />
<rect x="348" y="220" width="4" height="10" fill="#4fc3f7" />
<text x="20" y="225" font-size="12" fill="#263238">Orifice jewel (sapphire, ruby, or diamond)</text>
<line x1="280" y1="222" x2="336" y2="224" stroke="#546e7a" />
<rect x="300" y="230" width="100" height="70" fill="#cfd8dc" stroke="#37474f" />
<rect x="335" y="230" width="30" height="70" fill="#eceff1" />
<line x1="350" y1="230" x2="350" y2="300" stroke="#29b6f6" stroke-width="3" />
<rect x="400" y="255" width="110" height="22" fill="#ffe082" stroke="#f9a825" />
<text x="520" y="262" font-size="12" fill="#263238">Abrasive inlet</text>
<text x="520" y="278" font-size="12" fill="#263238">(garnet in air stream)</text>
<text x="20" y="275" font-size="12" fill="#263238">Mixing chamber (Venturi vacuum)</text>
<line x1="220" y1="272" x2="300" y2="272" stroke="#546e7a" />
<rect x="325" y="300" width="50" height="125" fill="#78909c" stroke="#263238" />
<rect x="345" y="300" width="10" height="125" fill="#eceff1" />
<line x1="350" y1="300" x2="350" y2="425" stroke="#29b6f6" stroke-width="3" />
<text x="20" y="372" font-size="12" fill="#263238">Focusing tube (tungsten carbide)</text>
<line x1="215" y1="368" x2="325" y2="368" stroke="#546e7a" />
<polygon points="346,425 354,425 362,478 338,478" fill="#81d4fa" opacity="0.8" />
<text x="420" y="456" font-size="12" fill="#263238">Exiting jet (diverges slightly)</text>
<line x1="415" y1="452" x2="360" y2="452" stroke="#546e7a" />
<line x1="290" y1="425" x2="290" y2="478" stroke="#d32f2f" stroke-width="2" />
<line x1="283" y1="425" x2="297" y2="425" stroke="#d32f2f" stroke-width="2" />
<line x1="283" y1="478" x2="297" y2="478" stroke="#d32f2f" stroke-width="2" />
<text x="278" y="455" text-anchor="end" font-size="12" fill="#d32f2f">Standoff (about 1-3 mm)</text>
<rect x="200" y="478" width="300" height="30" fill="#bcaaa4" stroke="#4e342e" />
<rect x="346" y="478" width="8" height="30" fill="#ffffff" />
<text x="215" y="498" font-size="12" fill="#263238">Workpiece (kerf at center)</text>
<text x="350" y="530" text-anchor="middle" font-size="12" fill="#263238">Residual jet energy is dissipated in the catcher tank below</text>
</svg>

### Core Components

#### Orifice Assembly

The orifice is a jewel with a precisely drilled hole, mounted in a metal disk or holder, that forms the jet.

| Jewel material | Characteristics | Typical use |
| --- | --- | --- |
| Ruby | Lower cost, shorter life | Budget or low-duty cutting |
| Sapphire | Common default; good balance of cost and life | General job-shop AWJ and PWJ |
| Diamond | Very long life, higher cost, tolerant of water impurities | High-uptime production, 24/7 cells |

Orifice diameters generally range from about 0.003 in (0.08 mm) for micro or pure waterjet cutting to about 0.020 in (0.5 mm) for high-flow abrasive work. Jet coherence depends on orifice quality, inlet geometry, alignment with the mixing chamber, and water cleanliness. A damaged or partially clogged orifice often produces a split or fanned jet, which degrades cut quality.

#### On/Off Valve

A pneumatically actuated needle-and-seat valve starts and stops the jet quickly. Because it operates at full system pressure, its seat and seals are wear items. Fast, repeatable valve response matters for pierce timing and for clean path-end behavior.

#### Mixing Chamber

The mixing chamber sits below the orifice and holds the abrasive port. Its internal geometry affects vacuum level, abrasive entrainment efficiency, and jet alignment. Chamber wear from abrasive recirculation can produce uneven abrasive feed and an off-axis jet.

#### Focusing Tube (Nozzle)

The focusing tube, also called the mixing tube or nozzle, accelerates and aligns the abrasive-laden jet. Typical properties:

- **Material:** tungsten carbide or composite carbide grades. Premium grades last longer but cost more.
- **Length:** commonly about 75-150 mm (3-6 in). Longer tubes give better particle acceleration and smoother cuts but are more exposed to collisions.
- **Bore diameter:** commonly about 0.020-0.050 in (0.5-1.3 mm).
- **Sizing rule of thumb:** the bore is about 2.5-3.5 times the orifice diameter.

As the bore wears and widens, kerf width grows, the jet becomes less coherent, and cut quality declines.

#### Abrasive Delivery

Garnet, commonly 80 mesh (about 180 µm), is stored in a hopper or bulk feeder, metered through an adjustable valve, and carried through a flexible hose into the head. Good practice includes:

- Keeping the abrasive dry, since moisture causes clumping and unstable feed.
- Using a dedicated abrasive on/off valve at the head to shorten the start/stop delay.
- Monitoring feed with an abrasive-flow or low-level sensor.

Typical abrasive-to-water mass ratios are approximately 0.1-0.3, but actual values depend on the head design.

#### Collision Protection and Height Sensing

- **Breakaway mount:** a magnetic or spring-loaded coupling that releases on impact and triggers a stop signal.
- **Height sensing:** touch probes, capacitive sensors, or ultrasonic sensors maintain the standoff distance on warped or formed parts.
- **Jet guard or shroud:** reduces spray and noise but must not block visibility or sensors.

### Head Types and Configurations

| Type | Description | Typical use |
| --- | --- | --- |
| Fixed vertical AWJ | Standard 3-axis head, jet always vertical | 2D profile cutting of plate |
| Dynamic or tilting head | Adds one or two tilt axes to compensate for taper and lag | Tight-tolerance 2D parts, thick plate |
| 5-axis head | Continuous A/B tilt, with commonly cited tilt ranges of roughly ±55-60° depending on vendor | Bevels, countersinks, 3D shapes |
| Robot-mounted head | Compact head on a 6-axis wrist | 3D trimming of formed composites and plastics |
| Pure waterjet head | Small orifice, no abrasive, low flow | Soft materials, food, foam, gaskets |
| Multi-head array | Two or more heads on one carriage at fixed spacing | Gang cutting for higher throughput |
| Micro-jet head | Very small orifice and focusing tube | Fine features and small parts |
| Suspension jet head | Abrasive pre-mixed in the water, no Venturi mixing | Lower-pressure or remote-handling applications |

### Fluid and Abrasive Supply Path

```mermaid
flowchart LR
    A["Water inlet and filtration"] --> B["Intensifier or direct-drive pump"]
    B --> C["Accumulator and pressure control"]
    C --> D["High-pressure tubing and swivels"]
    D --> E["On/off valve"]
    E --> F["Orifice jewel"]
    F --> G["Mixing chamber"]
    H["Abrasive hopper and metering valve"] --> G
    G --> I["Focusing tube"]
    I --> J["Workpiece"]
    J --> K["Catcher tank"]
```

An **intensifier** is a hydraulic pressure multiplier that boosts oil pressure into ultra-high water pressure, and a **direct-drive pump** uses a crankshaft with plungers. Either supplies the head. Water quality matters: low dissolved solids and fine filtration (commonly around 1 µm or finer, though requirements vary by vendor) reduce orifice scaling and wear.

### Process Parameters and Cut Quality

#### Parameter Effects

| Parameter | Effect of increasing it | Notes |
| --- | --- | --- |
| Pressure | Higher cutting speed, lower taper | Raises wear and power consumption |
| Traverse speed | Lower cost per part but more taper, striation, and lag | Lowest-quality settings are used only for rough separation |
| Abrasive flow | Faster cutting up to an optimum, then diminishing returns | Excess abrasive crowds the jet and wastes material |
| Standoff | Wider kerf, more taper, rougher surface | Keep it small and consistent |
| Orifice diameter | Higher flow, higher cutting capacity, wider kerf | Requires more pump power |
| Abrasive mesh size | Finer mesh gives a smoother surface but slower cutting | Coarser mesh cuts faster |
| Focusing tube wear | Wider kerf, worse jet quality | Replace based on measured performance |

#### Quality Levels

Cutting systems commonly define quality levels, often labeled Q1 to Q5, where Q1 is rough separation and Q5 is the finest finish. Speed for a given thickness drops substantially as quality level increases. Exact speed ratios vary with material, head, and vendor model, so use the manufacturer's cut tables as the starting point.

#### Taper and Lag

- **Taper:** a V-shaped kerf that is narrower at the bottom, caused by energy loss as the jet penetrates. Tilting heads compensate by angling the jet.
- **Lag:** the lower part of the jet trails behind the nozzle position. It causes inaccuracies at corners and small radii, which controllers address by slowing down in corners.

### Sizing Reference

The table below scales flow with orifice area ($Q \propto d^2$) from the 0.010 in case at 60,000 psi. Values are approximate, and manufacturer ratings vary.

| Orifice (in) | Approx. focusing tube (in) | Approx. flow at 60,000 psi | Approx. pump power |
| --- | --- | --- | --- |
| 0.007 | 0.020-0.021 | 0.24 gpm (0.9 L/min) | 8 hp |
| 0.010 | 0.030 | 0.48 gpm (1.8 L/min) | 17 hp |
| 0.012 | 0.036 | 0.69 gpm (2.6 L/min) | 24 hp |
| 0.014 | 0.040 | 0.94 gpm (3.6 L/min) | 33 hp |
| 0.016 | 0.050 | 1.23 gpm (4.7 L/min) | 43 hp |

Power is estimated from $\text{hp} \approx \dfrac{\text{psi} \times \text{gpm}}{1714}$.

### Piercing Strategies

Piercing, the initial penetration of the material, is the most stress-inducing part of the cut. Common methods:

- **Direct (static) pierce:** a stationary dwell at full pressure. It is simple but can chip or crack brittle materials.
- **Low-pressure or ramped pierce:** starts at reduced pressure and ramps up, reducing shock in glass, ceramics, stone, and laminated composites.
- **Dynamic pierce:** the head moves slowly in a small pattern while piercing, which reduces material stress.
- **Edge start or pre-drilled hole:** avoids the pierce entirely.
- **Vacuum-assisted pierce:** a vacuum-assist device helps prevent chipping in fragile materials.
- **Pierce in scrap:** place the pierce point in waste material and lead into the contour.

### Robot Integration

#### Tool Center Point Setup

A **tool center point (TCP)** is the reference point on the tool whose position the robot controller tracks. For a waterjet head, define the TCP on the jet axis, with the tool Z axis aligned to the jet direction. Common practice is to place the TCP at the point where the jet meets the surface, which is the focusing tube exit offset by the standoff distance. Calibrate the TCP with a pointer or fixture, and confirm the jet axis alignment because a tilted or deflected jet shifts the effective cut line.

#### Mechanical Considerations

- **High-pressure tubing routing:** stainless steel high-pressure tubing has a minimum bend radius and limited flexibility. Use coiled tubing sections or high-pressure swivels at moving joints, and observe the manufacturer's rotation limits.
- **Weight and rigidity:** keep the head, valve, and mount light. A heavy head reduces path accuracy and dynamic performance.
- **Jet reaction force:** the jet exerts a thrust of approximately $F \approx \dot{m}\,v$. For the example below, this is on the order of 26 N [Inference; ideal value]. Thin or flexible parts must be fixtured so this force does not deflect them.
- **Catcher design:** because the jet retains significant energy after exiting the workpiece, 3D robot cutting requires a catcher, a sacrificial backing, or a purpose-built catch tool positioned beneath the cut. This is the main design challenge of robotic waterjet cells.
- **Path accuracy:** articulated robots generally have lower absolute accuracy than rigid gantries. Plan tolerances accordingly, and use calibration and on-part referencing where tight tolerances are required.

#### Cycle Sequencing

```mermaid
flowchart TD
    S["Move to approach height"] --> P1["Open water valve at reduced pierce pressure"]
    P1 --> P2["Open abrasive valve"]
    P2 --> P3["Pierce dwell while pressure ramps to cutting pressure"]
    P3 --> P4["Start contour motion"]
    P4 --> P5["Follow path with corner and lag compensation"]
    P5 --> P6["Close abrasive valve first"]
    P6 --> P7["Purge briefly then close water valve"]
    P7 --> P8["Retract to safe height"]
```

Closing the abrasive valve before the water valve lets the head purge residual abrasive, which helps prevent clogging in the focusing tube. This sequence is typical, but the exact order and timing differ between systems.

**Example**

The following pseudocode uses a hypothetical robot API to show the control logic for one contour:

```python
def cut_contour(robot, head, path, p):
    robot.move_to(path.start, offset_z=p.approach_height)
    robot.move_to(path.start, offset_z=p.standoff)

    head.set_pressure(p.pierce_pressure)
    head.water_on()
    head.wait_stable(p.stabilize_s)
    head.abrasive_on()

    head.ramp_pressure(p.cut_pressure, duration=p.pierce_dwell_s)

    for segment in path.segments:
        speed = p.speed_for(segment.curvature)   # slow down in tight corners
        robot.move_along(segment, speed=speed)

    head.abrasive_off()
    head.purge(p.purge_s)
    head.water_off()
    robot.retract(p.approach_height)
```

### Worked Calculation

The following script estimates the main jet quantities for a 0.010 in orifice at 60,000 psi, with an abrasive flow of 0.5 lb/min. The coefficients $C_v$ and $C_d$ are assumed typical values and will differ for real orifices.

```python
import math

PSI_TO_PA = 6894.757
LBMIN_TO_KGS = 0.45359237 / 60.0

d_in = 0.010
P = 60000 * PSI_TO_PA
rho = 1000.0
Cv, Cd = 0.95, 0.65
abrasive_kgs = 0.5 * LBMIN_TO_KGS

d = d_in * 0.0254
A = math.pi / 4 * d**2

v_ideal = math.sqrt(2 * P / rho)
v_jet = Cv * v_ideal
Q = Cd * A * v_ideal
m_w = rho * Q

P_h = P * Q
P_j = 0.5 * m_w * v_jet**2
ratio = abrasive_kgs / m_w
v_mix = m_w * v_jet / (m_w + abrasive_kgs)
thrust = (m_w + abrasive_kgs) * v_mix

print(f"Jet velocity (ideal):     {v_ideal:.1f} m/s")
print(f"Jet velocity (actual):    {v_jet:.1f} m/s")
print(f"Water flow:               {Q*6e4:.2f} L/min ({Q*6e4/3.78541:.3f} gpm)")
print(f"Hydraulic power:          {P_h/1000:.2f} kW")
print(f"Jet kinetic power:        {P_j/1000:.2f} kW")
print(f"Abrasive mass ratio:      {ratio:.3f}")
print(f"Mixture velocity (ideal): {v_mix:.1f} m/s")
print(f"Reaction force (ideal):   {thrust:.1f} N")
print(f"Garnet use:               {abrasive_kgs*3600:.1f} kg/h")
```

**Output**

```plaintext
Jet velocity (ideal):     909.6 m/s
Jet velocity (actual):    864.1 m/s
Water flow:               1.80 L/min (0.475 gpm)
Hydraulic power:          12.39 kW
Jet kinetic power:        11.19 kW
Abrasive mass ratio:      0.126
Mixture velocity (ideal): 767.3 m/s
Reaction force (ideal):   25.9 N
Garnet use:               13.6 kg/h
```

The ratio of kinetic to hydraulic power equals $C_v^2 \approx 0.90$ in this model. Pump efficiency, mixing losses, and wall friction reduce the power actually delivered to the workpiece.

### Consumables and Maintenance

Life values below are typical industry ranges. Actual life varies strongly with water quality, pressure, abrasive type, alignment, and duty cycle.

| Part | Function | Typical life | Failure signs |
| --- | --- | --- | --- |
| Orifice jewel (sapphire) | Forms the jet | Tens to a couple of hundred hours | Split or fanned jet, lower cutting speed |
| Orifice jewel (diamond) | Forms the jet | Hundreds to thousands of hours | Gradual jet quality loss |
| Focusing tube | Accelerates and aligns the jet | Tens to a couple of hundred hours | Wider kerf, rough cuts, off-axis jet |
| Mixing chamber | Entrains abrasive | Several hundred hours or more | Unstable abrasive feed, vacuum loss |
| Valve seat and seals | Starts and stops the jet | Hundreds of hours or more | Leaks, weeping at the nozzle, slow shutoff |
| High-pressure fittings | Connect tubing | Inspect periodically | Weeping at the cone, thread damage |

Maintenance practices:

- Bleed the system pressure to zero before servicing any high-pressure component.
- Use only manufacturer-rated fittings and tubing, and torque them to specification.
- Clean and inspect cone-and-thread connections, since contamination causes leaks.
- Replace the orifice and focusing tube on measured performance (kerf width, taper, jet shape), not only on elapsed hours.
- Inspect the focusing tube bore after any collision, even if the cut looks acceptable.

### Troubleshooting

| Symptom | Likely causes | Typical response |
| --- | --- | --- |
| Split or fanned jet | Damaged or dirty orifice, misalignment | Replace or clean the orifice, check alignment |
| Excessive taper | Speed too high, worn focusing tube | Reduce speed, replace the tube, use tilt compensation |
| Poor edge finish | Wrong quality level, worn nozzle, unstable abrasive flow | Slow down, check the nozzle and abrasive feed |
| Abrasive blockage | Wet abrasive, debris, feed hose kinks | Dry the abrasive, flush the line, check the hose |
| Weeping at the head | Worn seals, loose or damaged fittings | Depressurize and service the fitting or valve |
| Short orifice life | Poor water quality, pressure spikes | Improve filtration and treatment, check the pump |
| Delamination during pierce | Pierce pressure too high | Use a low-pressure or ramped pierce, pierce in scrap |
| Frequent nozzle collisions | Warped part, no height sensing | Add height sensing and collision protection |

### Safety

- **Injection injuries:** ultra-high-pressure water can penetrate skin and cause severe injury. Never place any body part in or near the jet, and never check for leaks by hand.
- **Depressurization:** bleed down and lock out the system before maintenance.
- **Noise and spray:** jets cutting in air are loud, and mist and abrasive dust require shielding, ventilation, and appropriate personal protective equipment.
- **Guarding and risk assessment:** follow machinery safety principles such as ISO 12100 for risk assessment. For robotic cells, apply industrial robot safety requirements such as ISO 10218.
- **Component ratings:** every component in the high-pressure path must be rated for the maximum system pressure.

### Selection Guidance

| Application | Suggested head approach |
| --- | --- |
| Soft materials, food, foam, gaskets | Pure waterjet head with a small orifice |
| Thick metal plate, tight tolerance | Abrasive head with taper-compensating tilt |
| Bevels and 3D shapes | 5-axis abrasive head |
| Formed composite trimming | Lightweight robot-mounted head with a catcher or backing |
| Fine parts and small features | Micro-jet head |
| High-volume repetitive cutting | Multi-head array or diamond-orifice head for uptime |

**Key Points**

- A waterjet cutting head forms a high-velocity jet through a small orifice; in abrasive systems the jet entrains garnet in a mixing chamber and accelerates it in a focusing tube.
- Jet velocity scales with the square root of pressure, and flow scales with orifice area, so orifice size sets pump power demand.
- The orifice-to-focusing-tube ratio is typically about 1:3, and both are wear items whose condition directly controls cut quality.
- Taper and lag are inherent to the process; tilting heads and corner speed control compensate for them.
- Piercing strategy matters for brittle and laminated materials.
- Robot-mounted heads add challenges: tubing routing, TCP calibration, jet reaction force, and catching the residual jet.
- Behavior and consumable life vary by manufacturer, water quality, material, and duty cycle, so treat the figures here as starting points and follow vendor documentation.

**Related Topics**

- Orifice and nozzle wear mechanisms
- Ultra-high-pressure pump systems (intensifiers and direct-drive pumps)
- Abrasive types, mesh selection, and recycling
- Dynamic taper compensation and cutting models
- Waterjet cutting of composites and delamination control
- Catcher and jet-energy dissipation design
- Collision detection and standoff height control
- Robot TCP calibration for process tools
- Laser, plasma, and EDM cutting end-effectors
- Cell safety design for high-pressure fluid tooling