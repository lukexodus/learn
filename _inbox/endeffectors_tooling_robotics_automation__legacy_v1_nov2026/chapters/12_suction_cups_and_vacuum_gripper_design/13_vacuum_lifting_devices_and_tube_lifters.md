## Vacuum Lifting Devices and Tube Lifters


### Overview

A **vacuum lifting device** uses suction to attach to a load, so that an operator or a crane, hoist, or robot can raise, move, and place it. Unlike a vacuum gripper on a pick-and-place robot, which usually handles small loads at high cycle rates, a vacuum lifting device is typically designed for heavier loads (from a few kilograms to several tonnes), lower cycle rates, and direct human interaction or human supervision.

The most widely used category for manual handling is the **vacuum tube lifter**, also called a vacuum hose lifter or vacuum tube hoist. It consists of a flexible, airtight tube that acts both as a lifting element and as the vacuum path. A suction head (lifting head) is fixed at the bottom of the tube, and a vacuum generator is connected to the tube. When vacuum is applied, the tube extends or contracts and the load rises or lowers under the operator's control.

Other vacuum lifting devices include **crane-suspended vacuum lifters** (below-the-hook lifters with pads or frames), **vacuum lifting beams**, **tilting and rotating lifters**, **vacuum lifters on manipulators or balancers**, and **vacuum lifters on vehicles or excavators**.

**Key Points**

- A tube lifter relies on the pressure differential acting on the tube cross-section to produce lift, and on the load being held by suction at the lifting head. Both functions are controlled by the same vacuum.
- The suction attachment must be designed for the load, the surface, and the motion profile, with safety factors, redundancy, and failure indicators that follow the applicable lifting-equipment standards.
- Vacuum lifters are lifting accessories and are generally governed by machinery and lifting-equipment regulations that differ by region. Requirements for design, marking, testing, and operator training should be confirmed against the applicable standards and local regulations.
- Loss of vacuum can drop the load, so warning devices, reservoirs, check valves, and operating limits are central safety features.
- Published capacities, tube dimensions, and performance values are typical. Always confirm against the manufacturer's datasheet and manual for the specific device.

### Categories of Vacuum Lifting Devices

| Category | Description | Typical loads | Typical use |
| --- | --- | --- | --- |
| **Vacuum tube lifter** | Flexible tube plus suction head, operator-guided, vacuum controls lift and lower | Roughly 10 to 300 kg, higher with large systems | Sacks, boxes, panels, sheets, barrels, stones, glass, kerbs |
| **Crane-suspended (below-the-hook) vacuum lifter** | Frame or beam with suction pads hung from a crane or hoist | From hundreds of kilograms to many tonnes | Steel plate, concrete elements, glass panes, stone slabs, pipes |
| **Vacuum lifting beam / spreader** | Beam carrying several pads, often with a pad layout adjustment | Large sheets, panels | Glazing, façade elements, sheet metal bundles |
| **Tilting / rotating vacuum lifter** | Adds a powered or manual tilt or rotation axis | Plates, panels | Turning a pane from horizontal to vertical |
| **Vacuum lifter on a balancer or manipulator** | Pad or head on a pneumatic balancer or articulated arm | Light to medium loads | Assembly, packaging, ergonomics |
| **Vehicle-mounted vacuum lifter** | Attached to an excavator, loader, crane, or van | Kerbs, pavers, glass, pipes | Construction and installation |
| **Vacuum lifter for sacks and bags** | Tube lifter with a specialized sack head | Sacks 5 to 50 kg | Bag handling and palletizing |
| **Vacuum lifter for barrels and drums** | Head with a sealing ring or clamp | Drums, barrels | Chemicals, food, beverage |
| **Vacuum lifter for rolls and reels** | Special head for cylindrical loads | Paper reels, rolls | Paper and packaging |
| **Vacuum lifter for panels and sheets** | Flat plate with multiple pads or a perforated plate | Wood panels, plasterboard, sheet metal | Construction and manufacturing |

### Principle of Operation

#### Holding Force

The lifting head holds the load by the pressure differential between atmosphere and the vacuum inside the sealed pads. The theoretical holding force with $n$ sealed pads of effective area $A_{eff}$ at a vacuum differential $\Delta P$ is:

$$F_{hold} = n \cdot \Delta P \cdot A_{eff}$$

The effective area is a fraction of the nominal pad area and depends on the seal, the pad stiffness, and the surface. For the load $m$ with gravitational acceleration $g$ and dynamic factor $\phi$, the force requirement with a safety factor $S$ is:

$$F_{req} = S \cdot m \cdot g \cdot \phi$$

where the dynamic factor $\phi$ accounts for acceleration, swinging, and handling impacts. Standards and manufacturers define the value of $S$ and $\phi$, and the values depend on orientation, load type, and surface condition. For example, a larger safety factor is generally used for loads that are lifted vertically or at an angle (where friction contributes to holding) than for loads held horizontally. Verify the required factors against the applicable standard, such as EN 13155 (non-fixed load lifting attachments) or the local equivalent.

For a load held with the pad face vertical (side-lifting), the load is carried by friction between the pad and the load, so:

$$\mu \cdot F_{hold} \;\ge\; S \cdot m \cdot g \cdot \phi$$

where $\mu$ is the friction coefficient between the pad and the surface. This is why side lifting generally demands a much larger vacuum force than horizontal lifting. [Inference] Because $\mu$ can drop sharply on oily, wet, or dusty surfaces, side-lifting should be treated as a high-risk case requiring explicit verification.

#### Tube Lifter Lift Force

In a tube lifter, vacuum inside the flexible tube reduces the internal pressure, and the atmospheric pressure acting on the outside tends to collapse the tube lengthwise, so the tube shortens and raises the lifting head and load. The shortening force available is approximately:

$$F_{tube} \approx \Delta P_{tube} \cdot A_{tube}, \qquad A_{tube} = \frac{\pi d_{tube}^2}{4}$$

where $d_{tube}$ is the effective internal diameter and $\Delta P_{tube}$ is the vacuum differential inside the tube. The tube must produce enough force to lift the load plus the dead weight of the lifting head and any attachments:

$$F_{tube} \;\ge\; (m + m_{head}) \cdot g$$

[Inference] Real tubes have corrugations and wall stiffness, so the effective area and the available lift force differ from the simple estimate. Manufacturers publish capacity limits per tube diameter and working vacuum, and these should be used instead of the formula.

The operator controls the lifting height by modulating the vacuum in the tube (and hence the tube length) with a handle, usually through a **control handle** with a lever or a valve. A balanced operating range gives the operator the sense of a weightless load.

**Example:** For a 100 mm internal-diameter tube at a tube vacuum differential of 30 kPa:

$$A_{tube} = \frac{\pi (0.1)^2}{4} = 7.85\times10^{-3}\ \text{m}^2$$



$$F_{tube} \approx 30000 \times 7.85\times10^{-3} = 235.6\ \text{N}$$

which corresponds to about 24 kg of lift (235.6 / 9.81) before accounting for head weight and losses. A larger tube, a higher differential, or both are needed for heavier loads.

#### Tube Lifter Operation Sequence

```mermaid
flowchart TD
    A["Operator positions lifting head on load"] --> B["Handle opens: vacuum builds in head and tube"]
    B --> C{"Vacuum above the safe threshold?"}
    C -- "No" --> D["Warning indicator, lift not permitted"]
    C -- "Yes" --> E["Operator raises the load by increasing tube vacuum"]
    E --> F["Operator guides the load to the target"]
    F --> G["Operator lowers the load by reducing tube vacuum"]
    G --> H["Load rests on target"]
    H --> I["Operator releases: handle breaks the vacuum in the head"]
    I --> J["Head lifts clear, tube returns to rest position"]
```

In many designs, the lift/lower function and the grip/release function use separate controls on the handle, so that the load can be raised and lowered without releasing it. Some designs use a single lever with defined stages. The specific logic depends on the manufacturer.

### Tube Lifter Components

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-labelledby="tubeTitle">
<title id="tubeTitle">Vacuum Tube Lifter Layout (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" fill="currentColor">Vacuum Tube Lifter Layout (svg_diagram)</text>

<rect x="120" y="45" width="300" height="12" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<text x="270" y="40" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Overhead rail or crane</text>

<rect x="230" y="57" width="60" height="20" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<text x="260" y="71" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Trolley</text>

<rect x="470" y="55" width="110" height="50" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<text x="525" y="76" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Vacuum source</text>
<text x="525" y="92" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Blower or pump</text>

<path d="M470 80 L330 80 L290 70" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" />
<text x="400" y="74" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Supply hose</text>

<path d="M250 77 L270 85 L250 93 L270 101 L250 109 L270 117 L250 125 L270 133 L250 141 L270 149 L250 157 L270 165 L260 170" fill="none" stroke="currentColor" stroke-width="2" />
<text x="215" y="125" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">Flexible lifting tube</text>

<rect x="285" y="150" width="60" height="22" fill="currentColor" fill-opacity="0.18" stroke="currentColor" stroke-width="2" />
<text x="315" y="165" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Handle</text>
<text x="375" y="165" text-anchor="start" font-size="11" font-family="sans-serif" fill="currentColor">Controls: lift, lower, release</text>

<rect x="235" y="172" width="50" height="22" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<text x="170" y="188" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">Lifting head</text>

<path d="M225 194 L295 194 L285 214 L235 214 Z" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="190" y="214" width="140" height="50" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<text x="260" y="243" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Load</text>

<line x1="120" y1="270" x2="420" y2="270" stroke="currentColor" stroke-width="3" />
<text x="360" y="310" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Schematic only. Real tube lifters vary in suspension, handle design, and head type.</text>
</svg>

| Component | Function | Notes |
| --- | --- | --- |
| **Vacuum generator** | Provides vacuum flow and level | Electric blower (side-channel or regenerative), rotary vane pump, or compressed-air ejector |
| **Flexible lifting tube** | Carries vacuum and shortens or lengthens to lift or lower | Reinforced, airtight, with a corrugated or helical profile. Diameter sets capacity |
| **Suspension or trolley** | Supports the tube and lets the lifter travel | Fixed column, jib crane, gantry, rail with trolley |
| **Control handle** | Operator interface for lift, lower, grip, and release | Lever, rotary valve, or buttons. Often includes the vacuum indicator |
| **Lifting head (suction attachment)** | Contact with the load | Pad, plate, sack head, drum head, or special tool |
| **Vacuum reservoir** | Buffer for vacuum retention | Gives hold-up time if the supply fails |
| **Check or non-return valve** | Prevents rapid vacuum loss | Retains vacuum in the head in case of supply failure |
| **Vacuum gauge or indicator** | Shows vacuum status | Red/green zones, often visible at the handle |
| **Warning device** | Alerts on low vacuum | Acoustic or visual, may be mandated by the standard |
| **Filter** | Protects the generator | Dust and liquid protection, serviceable |
| **Safety valve and relief valve** | Limits maximum vacuum or provides protection | Protects tube and generator |
| **Emergency release or stop** | Safe state | Differs by design |
| **Load-holding mechanism (optional)** | Mechanical backup | Some heads add hooks, clamps, or bars as secondary retention |

### Vacuum Generators for Lifting Devices

| Generator type | Characteristics | Typical use | Notes |
| --- | --- | --- | --- |
| **Side-channel (regenerative) blower** | High flow, moderate vacuum (roughly 10 to 30 kPa differential, depending on model) | Porous loads, sacks, cartons, wood, concrete | Tolerates leakage, low maintenance, continuous running, noise |
| **Rotary vane pump** | Moderate flow, deeper vacuum (up to 80 to 90 kPa differential, depending on model) | Sealed loads, glass, steel plate | Needs oil or dry-running design, maintenance |
| **Compressed-air ejector** | No moving parts, compact, quick response | Light loads, mobile devices, hazardous areas | Air consumption, noise, limited efficiency |
| **Diaphragm or piston pump** | Low flow, deep vacuum | Small loads | Limited flow |
| **Claw or screw pump** | Higher flow with deeper vacuum | Large industrial systems | Cost |

Selection depends on load porosity, required vacuum, flow, duty cycle, and environment. [Inference] For a tube lifter, a blower is commonly used because the flexible tube needs a large volume flow to respond quickly, while pump-driven systems are common for sealed loads in crane-suspended lifters. Verify against the manufacturer's specifications.

### Suction Attachments (Lifting Heads)

| Attachment | Used for | Notes |
| --- | --- | --- |
| **Single round pad** | Small to medium flat loads | Simple, low cost |
| **Multiple round pads on a frame** | Flat loads, larger sheets | Pads can be positioned, valves per pad |
| **Oval or elongated pad** | Narrow or elongated loads | Good torque resistance |
| **Rectangular plate with sealing strip** | Boxes, cartons, panels | Large area, low vacuum |
| **Foam-faced plate** | Rough, porous, or uneven loads | High flow needed |
| **Sack head** | Sacks and bags | Perforated or foamed plate, often with a stiffening plate |
| **Bellows or conformable pad** | Uneven or curved surfaces | Tolerates height variation |
| **Barrel or drum head** | Round containers | Seals on the top face or lid |
| **Roll or reel head** | Cylindrical loads | Shaped contact surface |
| **Concave or convex head** | Curved loads such as pipes | Profile matched to the load |
| **Tilting head** | Rotating loads horizontally or vertically | Mechanical or powered tilt |
| **Magnetic and mechanical add-ons** | Combined handling | Added safety or secondary support |

Pad materials follow the same principles as other vacuum cups: NBR for general use, silicone for high temperature or marking-sensitive loads, polyurethane for abrasive surfaces, and foam for porous loads. Material choice should reflect marking, temperature, and cleaning requirements.

### Capacity and Sizing

#### Step-by-Step Sizing

1. **Define the load**: mass, dimensions, center of gravity, surface material, finish, porosity, flatness, and temperature.
2. **Define the lifting case**: horizontal, vertical (side), or tilted, and the maximum angle.
3. **Define the motion**: lifting height, speed, acceleration, swing, and handling by hand or crane.
4. **Determine the safety factor and dynamic factor** using the applicable standard and the risk assessment.
5. **Calculate the required holding force** and the required effective area at the chosen working vacuum.
6. **Choose pad type, size, and number** to provide the area, with a layout that is stable and symmetrical about the center of gravity.
7. **Check torque and tilting stability**.
8. **Select the generator and the tube** (for tube lifters) from the flow and vacuum requirements.
9. **Add safety devices**: reservoir, check valves, warning devices, and optionally mechanical backup.
10. **Validate** with a test load and document the rated capacity.

#### Worked Example: Horizontal Lift of a Panel

A 40 kg plywood panel is lifted horizontally by a 300 mm × 600 mm rectangular plate with a foam seal. The working vacuum is 20 kPa. The effective-area factor is assumed at 0.6, the safety factor at 2.0, and the dynamic factor at 1.2.

$$F_{req} = 2.0 \times 40 \times 9.81 \times 1.2 = 941.8\ \text{N}$$



$$A_{plate} = 0.3 \times 0.6 = 0.18\ \text{m}^2$$



$$F_{hold} = 20000 \times 0.18 \times 0.6 = 2160\ \text{N}$$

The result $2160 \ge 942$ passes with a margin. [Inference] A porous panel can leak significantly through its surface, so the achievable vacuum of 20 kPa depends on the blower's flow capacity against that leakage, which must be checked on the blower's flow curve and verified on a real panel.

#### Worked Example: Side Lifting of a Steel Plate

A 100 kg steel plate is carried with the plate surface vertical using two round pads of 200 mm diameter at a vacuum of 60 kPa. The effective-area factor is 0.9, the friction coefficient is $\mu = 0.5$, the safety factor is 3.0, and the dynamic factor is 1.2.

$$F_{req} = 3.0 \times 100 \times 9.81 \times 1.2 = 3532\ \text{N}$$

The normal holding force:

$$F_{hold} = 2 \times 60000 \times \frac{\pi (0.2)^2}{4} \times 0.9 = 2 \times 1885 \times 0.9 \cdot \ldots$$

Computing step by step:

$$A_{pad} = \frac{\pi (0.2)^2}{4} = 0.03142\ \text{m}^2, \qquad F_{pad} = 60000 \times 0.03142 \times 0.9 = 1696.5\ \text{N}$$



$$F_{hold} = 2 \times 1696.5 = 3393\ \text{N}$$

The friction-limited carrying capacity is:

$$\mu \cdot F_{hold} = 0.5 \times 3393 = 1696.5\ \text{N}$$

Since $1696.5 < 3532$, the design **fails**. Possible changes are to use more or larger pads, a higher-friction pad material, a mechanical support such as a lip or hook beneath the plate, or a different handling orientation. [Inference] The friction coefficient of 0.5 is an illustrative assumption. Oil, moisture, and dust can reduce it, so measured values or manufacturer data must be used.

#### Python Sizing Helper

```python
import math


def required_force_n(mass_kg, safety, dynamic, g=9.81):
    return safety * mass_kg * g * dynamic


def pad_force_n(dp_pa, dia_m, eff):
    return dp_pa * math.pi * dia_m**2 / 4 * eff


def horizontal_check(mass_kg, n_pads, dia_m, dp_pa, eff, safety, dynamic):
    f_req = required_force_n(mass_kg, safety, dynamic)
    f_hold = n_pads * pad_force_n(dp_pa, dia_m, eff)
    return f_req, f_hold, f_hold >= f_req


def side_check(mass_kg, n_pads, dia_m, dp_pa, eff, mu, safety, dynamic):
    f_req = required_force_n(mass_kg, safety, dynamic)
    f_normal = n_pads * pad_force_n(dp_pa, dia_m, eff)
    f_carry = mu * f_normal
    return f_req, f_carry, f_carry >= f_req


def tube_lift_kg(tube_dia_m, dp_pa, head_mass_kg=0.0, g=9.81):
    force = dp_pa * math.pi * tube_dia_m**2 / 4
    return force / g - head_mass_kg


# Horizontal panel (rectangular plate, equivalent area handled as one "pad")
f_req = required_force_n(40, 2.0, 1.2)
f_hold = 20_000 * (0.3 * 0.6) * 0.6
print(f"Panel: required {f_req:.0f} N, available {f_hold:.0f} N, ok={f_hold >= f_req}")

# Side lifting of a steel plate
r, c, ok = side_check(100, 2, 0.2, 60_000, 0.9, 0.5, 3.0, 1.2)
print(f"Side lift: required {r:.0f} N, friction capacity {c:.0f} N, ok={ok}")

# Tube lifter capacity estimate
print(f"Tube lift estimate (100 mm, 30 kPa, head 3 kg): {tube_lift_kg(0.1, 30_000, 3.0):.1f} kg")
```

**Output**



```
Panel: required 941 N, available 2160 N, ok=True
Side lift: required 3532 N, friction capacity 1696 N, ok=False
Tube lift estimate (100 mm, 30 kPa, head 3 kg): 21.0 kg
```

The helper illustrates first-order checks only. Real devices require compliance with the applicable lifting standards, tested ratings, and manufacturer data.

### Safety Considerations

#### Core Hazards

| Hazard | Cause | Consequence |
| --- | --- | --- |
| **Loss of vacuum** | Power failure, hose rupture, leaking pad, filter blockage, generator fault | Load falls |
| **Insufficient holding force** | Wrong pad, porous or rough surface, oil or water on surface, edge position | Load slips or peels off |
| **Overload** | Load exceeds rated capacity | Pad or tube failure, load falls |
| **Misuse** | Lifting at wrong angle, lifting off-center, lifting loads with unsuitable surface | Load drops or tilts |
| **Swinging and tilting** | Dynamic effects, torque | Load shifts, pad peels |
| **Hazardous surroundings** | People under the load, congestion | Crush or impact |
| **Pad damage** | Wear, cuts, contamination | Leakage |
| **Structural failure** | Frame, hose, or suspension | Load falls |
| **Control failure** | Faulty handle, valve | Unexpected release or lift |

#### Safety Features

| Feature | Purpose |
| --- | --- |
| **Vacuum indicator** (gauge or lamp) with a clearly marked safe zone | Operator sees whether the vacuum is adequate before lifting |
| **Warning device** (acoustic or visual) for vacuum loss | Gives the operator time to lower the load |
| **Vacuum reservoir** | Retains vacuum for a defined time after a power or supply failure |
| **Non-return (check) valve** | Reduces vacuum loss on supply failure |
| **Release interlock** | Prevents unintended release while the load is raised |
| **Handle safety latch** | Prevents accidental operation of the release |
| **Redundant pads or separate circuits** | Keeps holding force if one pad leaks |
| **Mechanical secondary holding** (hook, fork, clamp) | Backup if vacuum fails |
| **Overpressure and over-vacuum protection** | Protects tube, pads, and generator |
| **Strain relief and anti-whip on hoses** | Protects against hose failure |
| **Load limit marking and signage** | Safe working load marked on the device |
| **Safe-failure design** | Lowers load slowly if power fails |

In many standards, the hold-up time after power failure is specified, and a warning device and the means to lower the load safely are required. For example, EN 13155 and ISO 4309-related and EN 13001-related requirements, as well as ISO 12100 for risk assessment, are commonly cited for vacuum lifting devices and lifting attachments. [Inference] The exact clauses and minimum hold-up times differ among standards and regions and over time, so verify them against the current standards and the local regulations.

#### Hold-Up Time

For a reservoir of volume $V_r$ and a leak flow $Q_{leak}$, the time for the vacuum differential to decay from $\Delta P_0$ to a minimum holding level $\Delta P_{min}$ is approximately, assuming a constant leak mass flow and isothermal behavior:

$$t_{hold} \approx \frac{V_r \,(\Delta P_0 - \Delta P_{min})}{P_{atm}\, Q_{leak}}$$

where $Q_{leak}$ is expressed as an equivalent volumetric flow at atmospheric pressure. [Inference] This is a linear approximation that applies when the pressure changes are small relative to atmospheric pressure and the leak is roughly constant. The real leak depends on pressure, and the system includes the pad and tube volume as well as the reservoir. Measure the decay time on the actual device.

**Example:** A system with a total effective volume of 8 L, a working vacuum differential of 60 kPa, a minimum holding level of 40 kPa, and a leak of 0.4 L/min (at atmosphere) would give:

$$t_{hold} \approx \frac{8 \times (60 - 40)}{101.3 \times 0.4} = \frac{160}{40.5} \approx 3.95\ \text{min}$$

The real decay time should be measured, since leak behavior and pad flexure change the result.

#### Operating Rules (Typical)

- Do not exceed the rated capacity, and consider the load's center of gravity.
- Do not lift loads on unsuitable surfaces (dirty, oily, wet, rough, or porous unless approved).
- Check the vacuum indicator and wait for the safe indication before lifting.
- Do not walk or stand under a suspended load.
- Do not lift people.
- Keep the load low during transport, with a clear path.
- Do not use the device in an environment for which it is not rated (temperature, ATEX zones, chemicals, outdoors, rain).
- Do not modify or repair the device without authorization.
- Train operators in the correct use and in the response to warnings.
- Carry out the periodic inspections required by the standard and the manufacturer.

### Environmental and Load Surface Considerations

| Factor | Effect | Mitigation |
| --- | --- | --- |
| **Surface roughness** | Leakage, reduced vacuum | Foam seal, bellows pad, higher-flow generator |
| **Porosity** | Air passes through the load | Blower, large foam pad, perforated plate |
| **Oil, water, dust** | Reduced friction and sealing | Clean the load or pad, choose a compatible pad material |
| **Temperature** | Pad hardening or softening, pad material limits | Material selection (silicone, FKM), temperature ratings |
| **Curvature** | Gap under the pad | Shaped or bellows pad |
| **Coating or film on the load** | May peel or mark | Check compatibility, reduce the vacuum |
| **Wind loads (outdoor)** | Extra dynamic load on large panels | Include wind in the dynamic factor, restrict use |
| **Altitude** | Lower atmospheric pressure reduces the available differential | Derate holding force |
| **Hazardous atmosphere** | Ignition risk | Use equipment rated for the zone (for example, ATEX) |

#### Altitude Derating

The maximum achievable vacuum differential cannot exceed the local atmospheric pressure. At altitude, atmospheric pressure is lower, so the holding force falls. A first estimate of local atmospheric pressure uses the barometric formula:

$$P_{atm}(h) \approx P_0 \left(1 - \frac{L h}{T_0}\right)^{\frac{g M}{R L}}$$

where $P_0 = 101.325$ kPa, $T_0 = 288.15$ K, $L = 0.0065$ K/m, $M = 0.02896$ kg/mol, $R = 8.314$ J/(mol·K), and $h$ is the altitude in meters. For practical use, the ratio $P_{atm}(h)/P_0$ is approximately 0.89 at 1000 m and about 0.79 at 2000 m. [Inference] Because the vacuum differential achieved by a generator is limited by the local atmospheric pressure, the derating applies roughly in proportion, but the exact effect depends on the generator type and should be confirmed with the manufacturer.

### Types of Tube Lifters in More Detail

#### By Suspension

| Suspension | Description | Typical use |
| --- | --- | --- |
| **Fixed column or post-mounted** | Tube on a rotating column | Fixed workstation |
| **Jib crane** | Pivoting arm with tube | Wider reach |
| **Overhead rail with trolley** | Tube travels along a rail | Linear route, warehouse |
| **Gantry or bridge crane** | Tube on a trolley with 2D movement | Large areas, production halls |
| **Mobile or wheeled base** | Self-contained unit on wheels | Flexible use, short-term sites |
| **Vehicle-mounted** | On a truck or loader | Construction, logistics |

#### By Handle Concept

| Handle concept | Description |
| --- | --- |
| **Single-lever handle** | One lever controls lift and lower, and a thumb button or secondary valve controls grip and release |
| **Two-stage handle** | Separates grip and lift functions |
| **Rotating grip handle** | Twist to lift, push to release |
| **Remote or wireless control** | For crane-mounted or robot-assisted lifters |
| **Hands-free or foot control** | Frees both hands for guiding |

#### By Load Type

| Load | Head and generator typical for the application |
| --- | --- |
| **Sacks and bags** | Sack head with perforated or foam face, blower |
| **Cartons and boxes** | Rectangular foam plate, blower |
| **Barrels and drums** | Sealing ring or drum head, blower or pump |
| **Sheet metal and glass** | Round or oval pads, pump |
| **Stone and concrete** | Large foam pad or sealed pad, pump |
| **Wooden boards and panels** | Foam plate, blower |
| **Pipes and tubes** | Profiled head, pump |

### Integration with Other Systems

| System | Integration notes |
| --- | --- |
| **Overhead crane or hoist** | Suspension points, load rating of the crane, tilting and rotation, rope slack |
| **Pneumatic balancer** | Balancer carries the weight, vacuum only holds the load |
| **Robot or manipulator** | Vacuum lifter as an end-effector, with a larger payload, load sensing, and safety circuits |
| **Conveyor or palletizer** | Load presentation, pick position |
| **Warehouse management** | Data logging, usage counters |
| **Power supply** | Voltage and frequency per region, battery operation for mobile units |
| **Maintenance system** | Counters for hours and cycles, service intervals |

When a vacuum lifter is used as an end-effector on a robot, the same lifting-safety considerations apply in addition to robot safety requirements. [Inference] The responsible integrator should perform a risk assessment per ISO 12100, and per ISO 10218 and ISO/TS 15066 where collaborative operation is involved.

### Inspection, Testing, and Maintenance

| Task | Typical frequency | Notes |
| --- | --- | --- |
| **Pre-use check** | Each shift or before use | Pad condition, hoses, vacuum indicator, controls, warning device |
| **Functional vacuum test** | Daily or per shift | Check vacuum level and hold time |
| **Visual inspection of the structure** | Weekly or monthly | Cracks, deformation, loose fasteners |
| **Hose and tube inspection** | Weekly or monthly | Cracks, abrasion, kinks, leaks |
| **Pad replacement** | Condition-based | Wear, cuts, hardening, leaks |
| **Filter cleaning or replacement** | Per manufacturer, shorter in dusty areas | Clogging reduces flow |
| **Generator service** | Per manufacturer | Bearings, vanes, oil, brushes |
| **Load test** | At commissioning and periodic, per standard | Test with a defined proof load. Interval and factor from the standard and local regulation |
| **Hold-up time test** | At commissioning and periodic | Measure the vacuum decay time |
| **Warning device test** | Periodic | Verify alarms |
| **Documentation** | Continuous | Inspection log, test certificate, repair records |

Periodic examination of lifting accessories by a competent person is required in many jurisdictions, and the interval and the content differ by country. Confirm the local regulatory requirements.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Lifter will not hold the load | Pad leak, worn seal, load surface porous or dirty, blocked filter | Clean or replace the pad, clean the load, replace the filter, check the hose |
| Vacuum indicator fails to reach the safe zone | Leak, weak generator, blocked filter, open valve | Leak-test, check the generator, clean filters, check valves |
| Tube does not lift to full height | Tube leak, insufficient vacuum, tube too small for the load | Check the tube for holes, check the generator, use a larger tube |
| Lifter drifts up or down | Handle valve leak, tube leak | Service the handle, replace the tube |
| Load swings or tilts | Off-center pick, insufficient pad spread | Move the pad toward the center of gravity, add pads, use a tilting head |
| Pad peels off at the edge | Pad too close to the edge, flexible load | Reposition, use more pads, add a support |
| Noisy blower | Worn bearings, blocked inlet, vibration | Service the blower, replace the filter |
| Vacuum drops during transport | Pad leak, hose movement, load deformation | Inspect and replace pads, check hose fittings |
| Warning alarm sounds | Vacuum below the threshold | Lower the load safely, find the cause |
| Marks on the load | Pad material, dirty pad | Use a nonmarking pad, clean pads |
| Slow response | Large tube volume, weak blower | Check the blower capacity, use a larger or faster generator |
| Overheating of the blower | Continuous duty, blocked airflow | Check cooling, use an intermittent duty, clean filters |
| Operator fatigue | Poor balance, heavy head, wrong handle design | Use a lighter head, adjust the handle, reconsider the load balance |
| Pad grips poorly outdoors | Rain, ice, dust | Dry the surface, use appropriate pad material, restrict use |
| Power failure and load drops | No reservoir or check valve | Add reservoir and check valve, review the safety design |

### Selection Flow

```mermaid
flowchart TD
    A["Define load: mass, size, surface, porosity"] --> B{"Mass above about 300 kg or large format?"}
    B -- "Yes" --> C["Crane-suspended vacuum lifter or lifting beam"]
    B -- "No" --> D{"Manual guiding by one operator?"}
    D -- "Yes" --> E{"Surface porous or rough?"}
    D -- "No" --> F["Vacuum lifter on balancer, manipulator, or robot"]
    E -- "Yes" --> G["Tube lifter with blower and foam or sack head"]
    E -- "No" --> H["Tube lifter with pump or high-vacuum generator and pad head"]
    C --> I["Check orientation, tilt, rotation, and safety factors"]
    G --> I
    H --> I
    F --> I
    I --> J["Add reservoir, check valve, vacuum indicator, and warning device"]
    J --> K["Verify against standards, risk assessment, and test load"]
```

### Alternatives and Complementary Approaches

- **Mechanical grabs and clamps** for loads with suitable edges or handles.
- **Magnetic lifters** for ferrous plate and sections.
- **Pneumatic balancers and manipulators** with a mechanical gripper for repetitive handling.
- **Vacuum plus mechanical hybrid lifters** that add forks, hooks, or support bars for safety.
- **Electric chain hoists with load handling attachments** where no suction is possible.
- **Lifting and positioning aids with ergonomic assist** (zero-gravity arms) for light loads.
- **Robotic handling cells** where volume and repeatability justify automation.

**Conclusion**

Vacuum lifting devices extend suction gripping from small pick-and-place tasks to manual and crane-assisted handling of sacks, boxes, panels, sheets, drums, glass, stone, and other loads. The tube lifter is the most common form for manual handling, in which the flexible tube provides the lift force and the lifting head supplies the grip. Reliable design depends on sizing pad area and vacuum for the load with appropriate safety and dynamic factors, choosing the right generator for the load's leakage, and providing the safety features that protect against vacuum loss, including reservoirs, check valves, indicators, warning devices, and, where needed, mechanical backup. Because failure can drop a load on people, all designs should follow the applicable lifting-equipment standards and local regulations, be validated by testing, and be operated and maintained by trained personnel. Capacities, factors, and intervals vary by device and jurisdiction, so confirm them against the manufacturer's documentation and current standards.

**Related Topics**

- Vacuum generators: blowers, pumps, and ejectors
- Foam gripper pads and sack heads
- Vacuum reservoirs, check valves, and safety circuits
- Below-the-hook lifting devices and crane integration
- Pneumatic balancers and ergonomic handling aids
- Lifting equipment standards and risk assessment (ISO 12100, EN 13155)
- Vacuum sensing, warning devices, and grip verification
- Cup materials: NBR, silicone, polyurethane, and FKM
- Cup wear, replacement, and cleaning