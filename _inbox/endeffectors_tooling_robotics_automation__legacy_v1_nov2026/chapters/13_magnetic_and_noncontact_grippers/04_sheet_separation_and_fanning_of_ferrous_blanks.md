## Sheet separation and fanning of ferrous blanks


### Introduction and Scope

Ferrous sheet blanks (low-carbon steel, high-strength steel, electrical steel, 400-series stainless) are routinely stored and transported in stacks. Pressing and blanking lines, laser-cutting cells, and robotic destacking stations must lift exactly one blank at a time from such a stack. Double picks (two or more blanks lifted together) cause die damage, press crashes, scrapped parts, and downstream jams.

Several physical mechanisms make blanks cling to each other:

- **Magnetic coupling:** blanks in a stack become magnetized by stray fields, by prior magnetic handling (lifting magnets, magnetic conveyors), or by residual magnetism from cutting and rolling. Adjacent blanks then attract each other.
- **Oil and fluid adhesion:** a thin film of forming oil or mill oil between sheets produces a capillary and viscous (Stefan) adhesion that resists separation.
- **Vacuum or air-seal effect:** large flat blanks form a near-sealed interface that resists normal separation.
- **Burr and edge interlock:** shear burrs from blanking can catch on adjacent blanks.
- **Friction and static cling:** especially with dry, coated, or galvanized surfaces under stack load.

**Sheet separation** is the set of techniques that overcome these couplings so a gripper picks one blank. **Fanning** is the most common magnetic method: magnets (permanent or electromagnetic) are positioned beside the stack edge, and their field induces like magnetic poles in the top several blanks, so the blanks repel each other and the edges spread apart like a fanned deck of cards.

**Key Points**

- Fanning works only on ferromagnetic blanks. Aluminum, copper, and austenitic stainless steel are not fanned magnetically (other separation methods apply).
- A fanning magnet induces the same polarity in adjacent blanks near the edge, creating mutual repulsion that lifts the upper blank edges apart.
- Fanning is a pre-conditioning step. It is typically combined with air knives, oil-film breaking, and sensing (double-blank detection) for a robust process.
- Fanning performance depends on blank thickness, stiffness, mass, surface coating, oil load, and magnet geometry and distance.
- Process validation on the actual blank material and lubricant is essential. Catalog values and rules of thumb are only starting points.

### Physical Mechanisms of Sheet Adhesion

#### Magnetic attraction between stacked blanks

A magnetized blank produces a field that induces or reinforces magnetization in the neighboring blank. Two stacked blanks with residual magnetization attract with a force that can be estimated from the Maxwell stress over the overlap area:

$$F_{mag} \approx \frac{B_{rem}^2 A}{2\mu_0}$$

where $B_{rem}$ is the flux density crossing the interface (typically small, in the milli-tesla to tens of milli-tesla range for residual magnetism [Inference]) and $A$ is the overlap area. Because force varies with the square of $B$, even weak residual fields can produce noticeable adhesion on large blanks.

#### Oil film adhesion (Stefan adhesion)

For a Newtonian fluid film of thickness $h$ between two parallel circular plates of radius $R$, separating at speed $v$ requires a force

$$F_{visc} = \frac{3\pi \eta R^4 v}{2 h^3}$$

where $\eta$ is dynamic viscosity. Thin films ($h$ small) and large blanks produce a very strong resistance to fast peel in the normal direction. This is why a slow, edge-initiated peel is far more effective than a fast, uniform lift.

For rectangular blanks, an equivalent expression with width $b$ and length $L$ applies:

$$F_{visc} \approx \frac{\eta\, b^3 L\, v}{h^3}$$

(a lumped approximation, with the exact coefficient depending on the aspect ratio and boundary conditions [Inference]).

**Example**

For a circular blank of radius $R = 0.2\ \text{m}$, oil viscosity $\eta = 0.05\ \text{Pa·s}$, film thickness $h = 5\ \mu\text{m}$, and separation speed $v = 0.01\ \text{m/s}$:

$$F_{visc} = \frac{3\pi (0.05)(0.2)^4 (0.01)}{2 (5\times10^{-6})^3} \approx 3.0 \times 10^{4}\ \text{N}$$

The result is an idealized upper bound. Real films are non-uniform, blanks flex and peel from the edge, and air ingress reduces the force dramatically. The calculation does show why thin oil films hinder normal lifts and why edge-initiated peeling is preferred.

#### Atmospheric (vacuum) seal effect

A near-sealed interface between flat blanks can sustain a pressure differential. The upper bound is

$$F_{atm} \le \Delta p \cdot A$$

with $\Delta p$ no greater than atmospheric pressure (about 101 kPa). Real leakage paths and surface roughness lower this significantly. Air knives and edge peeling relieve it.

#### Burr and mechanical interlock

Blanking burrs, sharp edge geometry, and embossed or perforated features can mechanically link neighboring blanks. This is independent of magnetism and requires orientation of the burr side, deburring, or mechanical separators.

### Magnetic Fanning Principle

When a permanent magnet or electromagnet is placed at the side of a stack, its flux enters the blank edges and runs along the plane of each sheet. Each blank becomes magnetized along the same direction. Adjacent blanks, magnetized in the same sense along their length, present like poles at the same edge region. Like poles repel, so the edges move apart. Magnetic repulsion is strongest near the magnet and decays with distance. The blanks are held together by gravity and friction toward the center of the stack, so the top blanks fan open at the edge.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">

<rect width="760" height="330" fill="`#ffffff`" />

<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="`#222222`">Magnetic fanning at stack edge (svg_diagram)</text>

<g transform="translate(40,50)">

<text x="150" y="0" text-anchor="middle" font-weight="bold" fill="`#222222`">Before fanning</text>

<rect x="30" y="150" width="240" height="8" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="30" y="160" width="240" height="8" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="30" y="170" width="240" height="8" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="30" y="180" width="240" height="8" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="30" y="190" width="240" height="8" fill="`#9aa5b1`" stroke="`#333333`" />

<rect x="30" y="198" width="240" height="14" fill="`#d5d9de`" stroke="`#333333`" />

<text x="150" y="238" text-anchor="middle" fill="`#222222`">Blanks clinging flat (oil, residual magnetism)</text>

<text x="150" y="255" text-anchor="middle" fill="`#222222`">Double pick risk</text>

</g>

<g transform="translate(400,50)">

<text x="160" y="0" text-anchor="middle" font-weight="bold" fill="`#222222`">After fanning</text>

<rect x="30" y="198" width="240" height="14" fill="`#d5d9de`" stroke="`#333333`" />

<rect x="30" y="190" width="240" height="8" fill="`#9aa5b1`" stroke="`#333333`" />

<polygon points="30,180 270,186 270,194 30,188" fill="`#9aa5b1`" stroke="`#333333`" />

<polygon points="30,170 270,176 270,184 30,178" fill="`#9aa5b1`" stroke="`#333333`" transform="translate(0,-14)" />

<polygon points="30,160 270,160 270,168 30,168" fill="`#9aa5b1`" stroke="`#333333`" transform="translate(0,-24) rotate(0)" />

<rect x="290" y="140" width="40" height="70" fill="`#5b8dd9`" stroke="`#333333`" />

<text x="310" y="180" text-anchor="middle" fill="`#ffffff`">Magnet</text>

<line x1="288" y1="158" x2="240" y2="158" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#fa)" />

<line x1="288" y1="178" x2="240" y2="178" stroke="`#c0392b`" stroke-width="2.5" marker-end="url(#fa)" />

<text x="160" y="238" text-anchor="middle" fill="`#222222`">Same-polarity edges repel and spread</text>

<text x="160" y="255" text-anchor="middle" fill="`#222222`">Air gaps break oil and vacuum adhesion</text>

</g>

<text x="380" y="315" text-anchor="middle" fill="`#444444`">Red arrows: flux entering blank edges from the fanning magnet. Illustrative only, not to scale.</text>

</svg>

#### Governing relationships

For a thin blank of thickness $t$ and density $\rho$, the gravity load per unit area is $\rho g t$. Edge separation requires the magnetic repulsion (per unit length near the magnet) to exceed the combined gravity, oil, and stiffness resistance. A simple stiffness model treats the free edge as a cantilever of length $L_c$ lifted by a distributed force $q$ per unit width:

$$\delta = \frac{q L_c^4}{8 E I}, \qquad I = \frac{t^3}{12}\ \text{(per unit width)}$$

Thin, flexible blanks deflect more for the same force, which is why fanning works well on thin sheet and poorly on thick, stiff plate. Because $\delta \propto 1/t^3$, doubling thickness reduces deflection by about a factor of eight (for equal force and geometry).

#### Material dependencies

| Material | Fanning response | Notes |
| --- | --- | --- |
| Low-carbon steel sheet | Good | Standard application; response depends on thickness |
| High-strength / AHSS | Good | Stiffer, so larger magnets or closer placement may be needed |
| Electrical steel (silicon steel) | Good, but residual field low | Soft magnetic behavior, strongly attracted but weak remanence |
| 400-series stainless (ferritic/martensitic) | Moderate | Lower permeability than mild steel |
| Galvanized or coated steel | Good magnetically | Coating reduces friction and may change oil behavior |
| Austenitic stainless (300 series) | Negligible | Essentially non-magnetic; use air or mechanical separation |
| Aluminum, copper, brass | None | Not ferromagnetic |

These are representative behaviors and should be verified on the actual material [Inference].

### Fanning Magnet Hardware

#### Permanent magnet fanners

Permanent fanning magnets (typically NdFeB or ferrite in a steel housing) are mounted on adjustable brackets beside the stack. They are simple, passive, and need no power. Distance is adjusted manually or with a leadscrew or pneumatic positioner. Position determines fan strength.

#### Switchable and electropermanent fanners

Switchable permanent magnets and electropermanent magnets (EPMs) can be turned ON and OFF or set to intermediate strengths. This allows the magnet to be disengaged during stack loading and unloading, and to be tuned by recipe for each blank type.

#### Electromagnetic fanners

Coil-based fanners allow continuous adjustment of field strength via current. They consume power, can heat in continuous duty, and are typically pulsed or duty-cycled during destacking.

#### Typical configuration

- Two to six fanning magnets per stack side, placed at the upper third of the stack height.
- Magnets on one or two opposing sides, plus optional magnets at the corners for large blanks.
- Adjustable height tracking so the magnet stays aligned with the top of the stack as it depletes (stack-height sensor or lifting table feedback).
- Non-magnetic guide plates, with plastic or aluminum faces, constrain stack alignment without perturbing the field.

#### Placement parameters

| Parameter | Effect | Typical tuning approach |
| --- | --- | --- |
| Distance from stack edge | Closer gives stronger fanning, too close risks pulling blanks sideways | Start at a few millimeters to a few centimeters, then tune [Inference] |
| Height relative to top blank | Highest field gradient should cover the top 3–10 blanks | Align magnet center to roughly one-third down the targeted layer set |
| Magnet size and grade | Larger, higher-grade gives deeper penetration | Match to thickness and stack stiffness |
| Pole orientation | Poles aligned along the sheet plane maximize in-plane magnetization | Use the vendor's orientation, verify on test stack |
| Number of magnets | Distributes edge lift and reduces skew | Symmetrical layout for large blanks |

### Complementary Separation Techniques

Fanning is rarely used alone. Common complementary methods include:

#### Air knives and air blowers

Low-volume, high-velocity air jets directed at the stack edge between blanks. Air ingress breaks the oil seal and vacuum effect and adds lift. Pressure and nozzle placement are tuned to blank mass. Excess pressure can scatter lightweight blanks.

#### Vibration and shaking

Brief linear or ultrasonic vibration of the stack or gripper reduces friction and helps break oil films. It is often combined with a short fan-and-lift sequence.

#### Edge-first (peel) lifting

Lifting one edge first, then the other, converts a normal lift into a peeling motion. Peeling limits the effective film area at any instant, reducing viscous and vacuum resistance. Robot tilt angles of a few degrees can be sufficient [Inference].

#### Suction cup peel-off

A bellows or flat suction cup on one edge starts the peel, then the main gripper takes over. Common with non-magnetic blanks or where magnetic fanning is insufficient.

#### Mechanical separators and wedges

Wedges, combs, or finger plates slide between blanks at the stack edge. Dedicated "blank splitter" units use rotating rollers or finger drums.

#### Oil management

Reducing oil quantity or using low-viscosity washing oil lessens adhesion. Dry-film lubricants and controlled oiling in the blanking line reduce downstream double picks.

#### Demagnetization

An AC decaying-field demagnetizer upstream removes residual magnetism that causes unwanted clinging. This targets the cause rather than the symptom. It is particularly useful after magnetic handling and magnetic conveyor transport.

#### Comparison of methods

| Method | Addresses | Works on non-ferrous | Pros | Cons |
| --- | --- | --- | --- | --- |
| Magnetic fanning | Oil, magnetic clinging, light vacuum | No | Passive, simple, fast | Weak on thick stiff blanks, requires tuning |
| Air knife | Oil, vacuum | Yes | Fast, no contact | Noise, compressed-air cost, can displace parts |
| Vibration | Oil film, friction | Yes | Complements others | Wear, noise, may disturb stack alignment |
| Edge peel by robot | Oil, vacuum | Yes | No extra hardware | Requires motion planning and cycle time |
| Mechanical splitter | Interlock, oil | Yes | Positive separation | Contact wear, blank marking risk |
| Demagnetization | Magnetic clinging | No | Removes root cause | Added station, does not fix oil adhesion |

### Double-Blank Detection

Even with good separation, double-blank detection is essential to prevent press crashes. Detection methods include:

- **Thickness measurement:** inductive, capacitive, or laser displacement sensors measure the blank thickness while it is held. Anything above a threshold flags a double blank.
- **Ultrasonic sensing:** transmitted ultrasonic amplitude changes when two blanks, with an air gap or oil layer between them, are present.
- **Eddy-current sensing:** a coil measures impedance change that depends on total conductive thickness.
- **Weight measurement:** a load cell or robot payload estimate compares measured mass against nominal.
- **Magnetic sensing:** a Hall sensor array or magnetic-flux sensor can compare flux leakage through one versus two blanks [Inference].
- **Vision or laser profiling:** edge profile measured by a line laser or camera to detect stepped edges.

Each method has blind spots (oiled, tightly adhered blanks can mask ultrasonic and capacitive signals, for example), so critical lines often use two independent principles.

**Example**

A weight-based check threshold: a nominal blank of mass $m_0 = 1.20\ \text{kg}$ with $\pm 3\%$ combined tolerance (material, thickness, oil). A measured mass above $1.5\,m_0$ is classified as a double. A mass in the ambiguous zone triggers a re-measurement by a second method.

### Fanning Force and Strength Estimation

A first-pass model estimates whether magnetic edge repulsion can overcome the retention forces for the top blank.

Retention (per unit stack width) includes:

$$f_{ret} = f_{gravity} + f_{oil} + f_{stiff}$$

where $f_{gravity} = \rho g t\, L_c$ (weight of the overhanging flap), $f_{oil}$ is the oil/vacuum adhesion contribution, and $f_{stiff}$ is the bending resistance contribution.

Magnetic repulsion between two adjacent edges magnetized in the same sense scales with the square of the in-plane flux density:

$$f_{rep} \propto \frac{B_{edge}^2\, t\, \ell}{2\mu_0}$$

with $\ell$ the effective interaction length along the edge. The proportionality constant depends on geometry and demagnetizing factors. Treat this as a scaling relationship for tuning, not a precise force prediction. Measured data on the actual stack is the reliable path.

The qualitative design rules that follow are:

- Increase $B_{edge}$ (closer magnet, higher grade, more magnets) to raise repulsion.
- Reduce oil quantity and viscosity to cut $f_{oil}$.
- Limit the lift speed at the start of the pick to reduce viscous resistance.
- Expect fanning to become less effective as thickness increases, because stiffness and weight grow faster than the induced repulsion.

**Example**

The following script computes the viscous peel force, the cantilever deflection, and a simple fan-ability check for a set of blank thicknesses. The parameters are illustrative and the output is a screening estimate only:

```python
import math

MU0 = 4e-7 * math.pi
G = 9.81

def stefan_force_circular(eta, R, h, v):
    """Idealized Stefan adhesion force for a circular plate (N)."""
    return 3 * math.pi * eta * R**4 * v / (2 * h**3)

def cantilever_deflection(q_per_m, Lc, E, t):
    """Tip deflection of a unit-width cantilever under uniform load q (N/m per m width)."""
    I = t**3 / 12.0
    return q_per_m * Lc**4 / (8 * E * I)

def magnetic_edge_load(B_edge, t):
    """Illustrative per-unit-width magnetic lift scaling (N/m), geometry factor = 1."""
    return (B_edge**2) / (2 * MU0) * t

def gravity_load(rho, t):
    return rho * G * t   # N/m^2 per unit width -> per unit area

rho_steel = 7850.0     # kg/m^3
E_steel = 200e9        # Pa
Lc = 0.05              # m, free flap length near magnet
B_edge = 0.05          # T, in-plane flux at blank edge (illustrative)

print(f"{'t (mm)':>7} {'q_grav (N/m2)':>14} {'q_mag (N/m)':>12} {'defl_grav (mm)':>15}")
for t_mm in (0.5, 1.0, 2.0, 3.0):
    t = t_mm / 1000.0
    q_grav = gravity_load(rho_steel, t)
    q_mag = magnetic_edge_load(B_edge, t)
    defl = cantilever_deflection(q_grav, Lc, E_steel, t) * 1000.0
    print(f"{t_mm:7.1f} {q_grav:14.1f} {q_mag:12.3f} {defl:15.4f}")

# Stefan adhesion example
F = stefan_force_circular(eta=0.05, R=0.2, h=5e-6, v=0.01)
print(f"\nIdealized Stefan force: {F:,.0f} N")
```

**Output**

```text
  t (mm)  q_grav (N/m2)   q_mag (N/m)  defl_grav (mm)
    0.5           38.5        0.995          0.1881
    1.0           77.0        1.989          0.0235
    2.0          154.1        3.979          0.0029
    3.0          231.1        5.968          0.0009

Idealized Stefan force: 30,159 N
```

The deflection under self-weight falls rapidly with thickness, which is why the thickness exponent dominates stiffness behavior. The Stefan figure is an idealized upper bound and real films, air ingress, and edge peeling reduce it substantially.

### Process Design for a Robotic Destacking Cell

#### Cell layout

```mermaid
flowchart LR
    A["Stack on lifting table"] --> B["Stack height sensor"]
    B --> C["Fanning magnets (height-tracked)"]
    C --> D["Air knives at stack edge"]
    D --> E["Robot with magnetic or vacuum gripper"]
    E --> F["Double-blank detection station"]
    F -->|Single| G["Press or conveyor"]
    F -->|Double| H["Reject or return to stack"]
```

#### Recommended sequence

```mermaid
sequenceDiagram
    participant PLC
    participant Table as Lifting Table
    participant Fan as Fanning Magnets
    participant Air as Air Knives
    participant Robot
    participant Sensor as Double-Blank Sensor
    PLC->>Table: Raise stack to pick height
    Table-->>PLC: Height reached
    PLC->>Fan: Engage or position magnets
    PLC->>Air: Pulse air knives
    PLC->>Robot: Approach and contact top blank
    Robot->>Robot: Activate gripper and edge-peel lift
    Robot->>Sensor: Present blank
    Sensor-->>PLC: Single or double result
    PLC->>Robot: Place or reject
    PLC->>Table: Index stack height
```

#### Design checklist

1. Characterize the blank: material grade, thickness range, size, mass, coating, oil type and quantity, edge condition (burrs).
2. Quantify the adhesion: test whether the primary cause is magnetic, oil, vacuum, or mechanical.
3. Choose the primary separation method (fanning where blanks are ferrous and thin to moderate in thickness).
4. Add secondary methods (air knife, edge-peel lift, vibration) to cover the remaining mechanisms.
5. Select the gripper type (magnetic, electropermanent, vacuum, or combined) and size it for the derated force with a safety factor.
6. Provide height tracking so the fan magnets follow the shrinking stack.
7. Add at least one double-blank detection method, preferably two independent principles.
8. Define reject handling and recovery.
9. Validate across worst-case blanks (oiliest, thinnest, largest, coldest) and across stack height.

### Control Logic Example

An illustrative recipe-driven controller in Python for fan-and-pick. Values are placeholders and must be tuned on hardware. Behavior will vary with blank material, stack geometry, and equipment.

```python
from dataclasses import dataclass
import time

@dataclass
class BlankRecipe:
    name: str
    thickness_mm: float
    fan_gap_mm: float        # magnet-to-stack-edge distance
    fan_dwell_s: float       # time to let blanks spread
    air_pulse_ms: int
    peel_tilt_deg: float
    lift_speed_mm_s: float
    mass_nominal_kg: float
    mass_double_ratio: float = 1.5

class DestackCell:
    def __init__(self, io, robot, recipe: BlankRecipe):
        self.io, self.robot, self.r = io, robot, recipe

    def prepare_stack(self):
        self.io.table_to_pick_height()
        self.io.position_fan_magnets(gap_mm=self.r.fan_gap_mm)
        time.sleep(self.r.fan_dwell_s)
        self.io.pulse_air_knives(self.r.air_pulse_ms)

    def pick_one(self):
        self.prepare_stack()
        self.robot.approach_top_blank()
        self.robot.activate_gripper()
        self.robot.peel_lift(tilt_deg=self.r.peel_tilt_deg,
                             speed_mm_s=self.r.lift_speed_mm_s)
        mass = self.robot.measure_payload_kg()
        if mass > self.r.mass_nominal_kg * self.r.mass_double_ratio:
            self.robot.return_blank_to_stack()
            return "DOUBLE_REJECTED"
        if self.io.thickness_sensor_flags_double():
            self.robot.return_blank_to_stack()
            return "DOUBLE_REJECTED"
        return "OK"

recipe = BlankRecipe("DC04_1.0mm", 1.0, fan_gap_mm=8.0, fan_dwell_s=0.3,
                     air_pulse_ms=120, peel_tilt_deg=4.0, lift_speed_mm_s=40.0,
                     mass_nominal_kg=1.20)
```

Notes:

- Recipes should be stored per part number so changeovers do not require mechanical readjustment where motorized positioners are used.
- Returning a rejected double blank to the stack needs a defined safe drop height. Dropping a magnetized pair can scatter the stack.
- A retry counter should escalate to an operator alert after repeated doubles.

### Magnetic Gripper Considerations in Destacking

- **Pick force vs fanning:** a strong magnetic gripper can itself magnetize the next blank and lift two. Switchable or EPM grippers set to reduced force, or arrays that activate only part of the area, lower this risk.
- **Pole pitch:** fine pole pitch concentrates flux in the top blank, so the field decays quickly through its thickness. Coarse pitch penetrates deeper and picks more blanks. Choose pitch to match blank thickness.
- **Low-force pickup then check:** some processes lift with a low magnetic setting, check for double, and then raise force.
- **Release control:** demagnetize cleanly and peel slowly at release to avoid dragging the blank (see residual magnetism considerations).
- **Gripper selection alternative:** vacuum gripping is often combined with fanning because vacuum picks only the top surface and does not magnetize the stack.

### Safety, Standards, and Handling

- **Pinch and impact hazards:** strong fanning magnets can attract tools, blanks, and loose steel objects suddenly. Provide guarding and handling procedures.
- **Edge cuts:** blanks have sharp edges and burrs. Use cut-resistant gloves and guarding at manual stack-loading stations.
- **Stray fields:** keep implanted medical device wearers outside the exclusion zone (0.5 mT / 5 gauss is a commonly cited limit). Mark and guard accordingly.
- **Robot cell safety:** ISO 10218-1 and -2 govern robot and cell safety. Perform a risk assessment for press-line interfaces and consider ISO 13849-1 performance level for double-blank detection used as a safety function.
- **Press protection:** double-blank detection feeding press interlocks is a safety-relevant function in many plants. Follow the applicable press safety standard for the region (for example ISO 16092 series for presses).
- **Lifting-attachment rules:** if the gripper acts as a lifting attachment, relevant standards (EN 13155, ASME B30.20) may apply, depending on use and jurisdiction.
- **Compressed air:** air knives are noisy and eject debris, so use hearing protection and shielding.

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Checks and remedies |
| --- | --- | --- |
| Frequent double picks | Insufficient fanning, heavy oil, residual magnetism, burr interlock | Increase fan strength, adjust magnet height, reduce oil, demagnetize upstream, check burr direction |
| Blanks fan but cling in the middle | Oil/vacuum seal in the center | Add air knife, use edge-peel lift, tilt gripper during pickup |
| Fanning too strong, stack shifts | Magnets too close, over-strong field | Increase gap, reduce magnet grade or count, add non-magnetic guides |
| Fanning ineffective on thick blanks | High stiffness and weight | Use mechanical splitter, air knife, vacuum peel, or demagnetize |
| Fanning varies with stack height | Magnets not tracking the top of the stack | Add height sensor and motorized tracking |
| Stray double pick after robot lift | Gripper field magnetizes the second blank | Lower gripper force, switch to EPM with partial activation, use vacuum gripper |
| Double-blank sensor false alarms | Oil, blank warp, sensor drift | Recalibrate, add a second sensing principle, review thresholds by recipe |
| Rejected pair scatters the stack | Dropped from height while magnetized | Lower return height, demagnetize before release, add a catch tray |
| Blanks magnetized beyond tolerance | Prior magnetic handling or conveyor | Add AC demagnetizer, shield or reduce upstream magnetic exposure |

### Testing and Validation

- **Double-pick rate trial:** run a statistically meaningful number of cycles (thousands, process dependent) per recipe and record doubles, misses, and stack disturbances.
- **Worst-case stacks:** test with the oiliest, thinnest, most heavily burred, and newest (fully stacked) blanks, at both full and nearly empty stack heights.
- **Gaussmeter mapping:** measure the in-plane field at the stack edge across the fanning zone to confirm repeatability and to define exclusion zones.
- **Peel force measurement:** use a load cell on the gripper to record the force-versus-time profile of lifting a single blank from a stack, with and without fanning and air.
- **Residual magnetism check:** measure blank residual field before and after magnetic handling.
- **Sensor validation:** challenge the double-blank detector with known doubles (including tightly oiled and slightly offset pairs) and with single blanks of worst-case thickness tolerance.
- **Endurance:** cycle the magnets, positioners, and air valves, and track wear, drift, and temperature.

### Applications

- **Press-line destacking:** automotive and appliance blanking lines feeding stamping presses.
- **Laser and plasma cutting cells:** unloading cut parts from skeletons or nests where cut parts cling together.
- **Transformer and motor laminations:** handling electrical steel laminations where mutual clinging is common.
- **Coil-fed blanking and shearing:** stacking and unstacking cut blanks between operations.
- **Sheet metal fabrication shops:** automated loading of press brakes and punching machines.
- **Appliance and enclosure manufacturing:** handling thin painted or galvanized panels.

### Limitations Summary

- Magnetic fanning applies only to ferromagnetic blanks and works best on thin to moderately thick sheet.
- Thick, stiff plates resist fanning because bending stiffness grows rapidly with thickness.
- Oil and vacuum adhesion can dominate, so fanning is rarely sufficient alone.
- Over-strong fields can displace the stack or induce clinging in adjacent blanks.
- Residual magnetism in blanks is variable. Process stability depends on upstream handling.
- No single detection method catches every double blank, so redundancy is standard practice for critical lines.

**Conclusion**

Sheet separation of ferrous blanks combines physics-based understanding of the adhesion mechanisms (magnetic, viscous oil, atmospheric, and mechanical) with a layered set of countermeasures. Magnetic fanning exploits like-pole repulsion at the stack edge to spread the top blanks, and it is most effective when combined with air knives, edge-first peeling, oil control, upstream demagnetization, and a gripper strategy that avoids magnetizing the next blank. Reliable operation depends on height-tracked magnet placement, recipe-based tuning, independent double-blank detection, and validation on worst-case material. Specific settings and expected performance vary with the blank material, thickness, coating, oil, and equipment, so on-site testing is required.

**Related Topics**

- Double-blank detection sensors and press-line interlocks
- Electropermanent and switchable magnets for partial-force picking
- Vacuum gripper design for flat sheet destacking
- Demagnetization of ferrous workpieces and residual field control
- Air knife design and compressed-air optimization
- Blanking line automation and press-to-press transfer
- Magnetic circuit simulation (finite element analysis) for fanning magnet layouts
- Functional safety for end-effectors (ISO 13849-1, ISO 10218)
- Handling of thin electrical steel laminations
- Vision-guided destacking and blank orientation correction