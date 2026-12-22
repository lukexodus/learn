## Permanent Magnet Grippers


### Overview

A **permanent magnet gripper** holds ferromagnetic workpieces (mainly iron and carbon or low-alloy steel) using the field of permanent magnets, without a continuous electrical supply. It needs no power to hold, no vacuum, and no sealing surface, so it handles perforated, oily, rough, and porous-looking steel parts that defeat suction cups.

The central design problem is **release**. A permanent magnet cannot be turned off, so the gripper must either:

- **Switch the magnetic circuit** internally, by rotating or sliding magnets so the flux is either routed through the workpiece (ON) or shorted inside the gripper housing (OFF).
- **Strip the workpiece mechanically** from a fixed magnet using an ejector, pusher plate, or wiper.
- **Pull the magnet away** from the workpiece surface with an actuator so that the air gap collapses the holding force.

**Key Points**

- Holding force is set by flux density in the contact gap and by the total pole contact area. It scales with the **square** of flux density and linearly with area.
- Real holding force depends heavily on workpiece material, thickness, surface condition, air gap, temperature, and load direction. A catalog rated pull force applies only to a thick, flat, clean, low-carbon steel plate with full contact.
- Side (shear) carrying capacity is only a fraction of pull-off capacity, because it is limited by friction.
- Thin sheet needs fine-pole-pitch magnets, because the flux must fit through the sheet thickness without saturating it.
- Rare-earth magnets (NdFeB, SmCo) give the highest force density, but they have temperature, corrosion, and brittleness limits that constrain the tool design.
- Strong static fields are a safety hazard (pinch points, implanted medical devices, magnetic media) and also attract swarf and stray ferrous tools.
- All published values here are typical. Always confirm against manufacturer datasheets and validate on the real workpiece.

### Working Principle

#### Magnetic Force at a Pole Face

The attractive force at a boundary between a magnetized region and a ferromagnetic workpiece follows from the magnetic energy density $B^2/(2\mu_0)$ in the gap. For a total pole contact area $A_p$ carrying a flux density $B_g$ normal to the surface:

$$F_{pull} = \frac{B_g^2 \, A_p}{2\mu_0}$$

where $\mu_0 = 4\pi \times 10^{-7}\ \text{H/m}$. This is an upper bound for an ideal contact and applies per pole face, so $A_p$ is the sum of all pole contact areas.

**Example:** With $B_g = 1.0\ \text{T}$ and $A_p = 1\ \text{cm}^2 = 10^{-4}\ \text{m}^2$:

$$F_{pull} = \frac{(1.0)^2 \times 10^{-4}}{2 \times 4\pi \times 10^{-7}} \approx 39.8\ \text{N}$$

Flux density sits inside the square, so a 10 percent drop in $B_g$ costs about 19 percent of the force.

#### Magnet and Air-Gap Model

A simple magnetic circuit of a permanent magnet of length $l_m$ and pole area $A_m$, facing a workpiece across an air gap $g$ with pole area $A_g$, gives (assuming no leakage flux and infinitely permeable steel):

$$B_g = \frac{B_r}{\dfrac{A_g}{A_m} + \dfrac{\mu_r \, g}{l_m}}$$

where $B_r$ is the remanence and $\mu_r$ is the recoil permeability (about 1.05 for NdFeB). With $A_g = A_m$:

$$B_g = \frac{B_r}{1 + \mu_r g / l_m}$$

The ratio $g / l_m$ controls gap sensitivity. A thin magnet loses force quickly with air gap, and a thick magnet tolerates it better.

**Example:** For $B_r = 1.3\ \text{T}$, $\mu_r = 1.05$, $l_m = 3\ \text{mm}$, and $g = 0.5\ \text{mm}$:

$$B_g = \frac{1.3}{1 + 1.05 \times 0.5/3} = \frac{1.3}{1.175} \approx 1.106\ \text{T}$$

The force relative to zero gap is $(1.106/1.3)^2 \approx 0.72$, a 28 percent loss from half a millimeter of paint, scale, or debris.

[Inference] This idealized model neglects leakage flux and fringing, so real grippers typically lose more force with air gap than it predicts. Use manufacturer force-versus-gap curves.

#### Switchable Permanent Magnet Principle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 290" width="720" height="290" role="img" aria-labelledby="swTitle">
<title id="swTitle">Switchable Permanent Magnet Gripper ON and OFF States (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" fill="currentColor">Switchable Permanent Magnet Gripper ON and OFF States (svg_diagram)</text>

<rect x="50" y="60" width="220" height="80" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<rect x="50" y="140" width="70" height="25" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<rect x="200" y="140" width="70" height="25" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<circle cx="160" cy="100" r="26" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="74" x2="160" y2="126" stroke="currentColor" stroke-width="1.5" stroke-dasharray="3 3" />
<text x="146" y="104" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">N</text>
<text x="175" y="104" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">S</text>
<rect x="40" y="165" width="240" height="30" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<path d="M85 150 L85 180 L235 180 L235 150" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" />
<text x="160" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Housing and pole shoes (soft iron)</text>
<text x="160" y="224" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">ON: magnet axis aligned with poles</text>
<text x="160" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Flux closes through the workpiece (dashed)</text>

<rect x="400" y="60" width="220" height="80" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="2" />
<rect x="400" y="140" width="70" height="25" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<rect x="550" y="140" width="70" height="25" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<circle cx="510" cy="100" r="26" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="484" y1="100" x2="536" y2="100" stroke="currentColor" stroke-width="1.5" stroke-dasharray="3 3" />
<text x="510" y="92" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">N</text>
<text x="510" y="116" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">S</text>
<ellipse cx="510" cy="100" rx="85" ry="34" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" />
<rect x="390" y="165" width="240" height="30" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<text x="510" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Housing and pole shoes (soft iron)</text>
<text x="510" y="224" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">OFF: magnet rotated 90 degrees</text>
<text x="510" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Flux short-circuited inside the housing</text>
<text x="360" y="276" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Schematic only. Real designs use varied rotor, slider, and pole-shoe geometries.</text>
</svg>

In a typical rotary switchable gripper, a diametrically magnetized cylinder sits between two soft-iron pole shoes. When the magnet axis lines up with the pole shoes, flux flows out of one pole shoe, through the workpiece, and back into the other (ON). When the magnet is rotated 90 degrees, the flux closes through the housing and little reaches the workpiece (OFF). Other designs use two stacked magnet sets that slide against each other, or a plunger that physically lifts the magnet away from the pole face.

[Inference] In the OFF state a small residual force remains, usually a few percent of the ON force. It depends on the design, the workpiece mass, and the surface condition, so check the datasheet for light or thin parts.

### Permanent Magnet Materials

| Material | Typical remanence $B_r$ | Typical max operating temperature | Corrosion | Mechanical | Gripper use |
| --- | --- | --- | --- | --- | --- |
| **NdFeB (neodymium-iron-boron)** | about 1.0 to 1.45 T | about 80 to 230 °C depending on grade | Poor without coating (Ni-Cu-Ni, epoxy, or sealed housing) | Brittle, can chip | Highest force density, most common in compact grippers |
| **SmCo (samarium-cobalt)** | about 0.8 to 1.15 T | about 250 to 350 °C | Good | Brittle | High temperature, harsh environments |
| **Alnico** | about 0.6 to 1.35 T | about 450 to 550 °C | Good | Relatively strong | Very high temperature, some switchable designs. Low coercivity, so it can demagnetize from contact with steel or stray fields |
| **Hard ferrite (ceramic)** | about 0.2 to 0.43 T | about 250 °C | Excellent | Brittle | Low cost, large pole areas, low force density |

These ranges are typical, and specific grades vary by supplier. Gripper housings commonly derate the magnet's maximum temperature to protect against irreversible loss.

#### Temperature Effects

Within the reversible range, remanence falls approximately linearly with temperature:

$$B_r(T) = B_r(T_0)\left[1 + \alpha\,(T - T_0)\right]$$

where $\alpha$ is the reversible temperature coefficient. Typical values are about $-0.09$ to $-0.12\ \%/°\text{C}$ for NdFeB, $-0.03$ to $-0.04\ \%/°\text{C}$ for SmCo, and about $-0.02\ \%/°\text{C}$ for Alnico. [Inference] Exact values depend on grade and on the operating point of the magnet in its circuit.

**Example:** For NdFeB with $\alpha = -0.0012\ /°\text{C}$ heated from 20 °C to 80 °C:

$$B_r(80) = B_r(20)\left[1 - 0.0012 \times 60\right] = 0.928\,B_r(20)$$

Because force scales with $B^2$, the pull force falls to about $0.928^2 \approx 0.86$ of its room-temperature value. This reversible loss recovers on cooling.

Above the grade's maximum operating temperature, **irreversible loss** can occur and the force does not recover on cooling. The loss depends on the magnet shape and operating point, and on any opposing field. Above the Curie temperature the magnet loses ferromagnetism completely, and re-magnetization is needed.

### Gripper Architectures

| Architecture | Operating principle | Release method | Typical use |
| --- | --- | --- | --- |
| **Fixed magnet with mechanical stripper** | Magnet always on, a pusher or wiper strips the part | Pneumatic or spring-driven stripper plate | Simple, low-cost, good for parts that tolerate a push |
| **Plunger (retracting-magnet) gripper** | Pneumatic cylinder moves magnet toward or away from the pole face | Retract the magnet to enlarge the gap | Sheet metal, stampings |
| **Rotary switchable permanent magnet** | Magnet rotated between ON and OFF positions | Rotate the magnet by pneumatic actuator, lever, or electric motor | General steel handling, robot end-effectors |
| **Sliding switchable permanent magnet** | Linear sliding of a magnet assembly | Shift the assembly by a pneumatic cylinder | Compact, flat grippers |
| **Multi-pole fine-pitch switchable magnet** | Narrow alternating poles with a switchable circuit | Switch the circuit | Thin sheet, laser-cut blanks, perforated sheet |
| **Pole-shoe grippers (shaped pads)** | V-shaped, concave, or custom pole shoes on a switchable magnet | Switch the circuit | Round bars, pipes, castings, curved parts |
| **Flexible-pole or articulated heads** | Spring-loaded or ball-jointed pole shoes | Switch the circuit | Uneven or tilted surfaces |
| **Hybrid permanent magnet with electric switching (electropermanent)** | Brief electrical pulse reverses a low-coercivity magnet inside a circuit with a fixed magnet | Reverse pulse | Separate topic. Mentioned only as an alternative where state-hold without power is needed with fast electrical switching |

A refresher on electropermanent magnets: they combine a high-coercivity magnet (such as NdFeB) and a low-coercivity magnet (such as Alnico) in one circuit, and a short current pulse through a coil flips the Alnico polarity to turn the external flux on or off, with no power needed to hold either state.

### Factors That Determine Holding Force

#### Workpiece Material

Force depends on how much flux the workpiece can carry before saturating, which varies with composition and heat treatment.

| Workpiece material | Typical relative holding force | Notes |
| --- | --- | --- |
| Low-carbon steel (for example, S235, 1010 to 1020) | about 100 % (reference) | Preferred |
| Structural and alloy steels | about 80 to 100 % | Depends on alloy and heat treatment |
| Hardened and high-carbon steel | about 60 to 90 % | Lower permeability and higher residual magnetism |
| Gray or cast iron | about 40 to 60 % | Graphite lowers permeability |
| Ferritic and martensitic stainless (for example, 430, 410) | about 40 to 60 % | Magnetic but lower permeability |
| Austenitic stainless (for example, 304, 316) | about 0 % (nominally) | Essentially non-magnetic. Cold working can create slight magnetism |
| Aluminum, copper, brass, titanium, plastics | 0 % | Cannot be held by magnet |

These percentages are rough indicators only. [Inference] They vary widely with composition and condition, so use manufacturer derating tables and test the actual material.

#### Workpiece Thickness and Saturation

The flux entering through the pole must flow laterally through the workpiece to the opposite pole. If the workpiece is too thin, it saturates and the excess flux leaks into the air, reducing holding force. For a pole of width $w_p$ along the flux path and flux density $B_g$ at the pole face, the flux density inside a workpiece of thickness $t$ is approximately:

$$B_{wp} \approx \frac{B_g \, w_p}{t}$$

To avoid saturation, $B_{wp}$ must stay below the saturation flux density $B_{sat}$ of the steel (typically about 1.6 to 2.0 T for low-carbon steel). The minimum thickness is therefore:

$$t_{min} \approx \frac{B_g \, w_p}{B_{sat}}$$

**Example:** With $B_g = 0.9\ \text{T}$, $w_p = 5\ \text{mm}$, and $B_{sat} = 1.8\ \text{T}$:

$$t_{min} = \frac{0.9 \times 5}{1.8} = 2.5\ \text{mm}$$

A sheet thinner than this would saturate and lose force at that pole spacing. This is why thin sheet needs **narrow poles** (small $w_p$). [Inference] In alternating multi-pole layouts, flux splits toward both neighboring poles and the effective requirement can be roughly half of this estimate. Confirm with manufacturer data.

#### Air Gap

Air gaps arise from paint, scale, rust, oil, dust, adhesive tape, protective film, surface curvature, roughness, and tilt. Because force scales with $B_g^2$, small gaps have large effects, particularly for short magnets (small $l_m$) and for sheet metal handling where tolerances are tight. Always read the manufacturer's force versus air-gap curve for the specific gripper.

#### Surface Condition and Geometry

| Factor | Effect |
| --- | --- |
| Surface roughness, mill scale, rust | Adds an air gap and lowers force |
| Paint, powder coat, plating | Adds a non-magnetic layer. Even 0.1 mm can cost significant force on thin-magnet designs |
| Oil, coolant | Reduces friction, so shear capacity can fall sharply, with little effect on pull-off |
| Flatness | Poor flatness reduces contact area |
| Curvature | Only a line or a small patch makes contact, so use shaped pole shoes |
| Holes and cutouts under the poles | Reduce the effective area and can saturate the remaining material |
| Edge proximity | Poles near the edge lose effective flux path, so keep poles inside the part boundary |
| Tilt and peeling | A part peeled from one edge releases at far lower force than a flat pull-off |

#### Load Direction and Friction

Holding force in pull-off is the full magnetic force, but in shear it is limited by friction:

$$F_{shear,max} = \mu \, F_{pull}$$

Typical friction coefficients between steel pole faces and steel parts fall in the range of about 0.1 to 0.3 on clean, dry surfaces, and lower with oil. [Inference] These are only illustrative, so measure on the real surface pair. A gripper that holds a part firmly in pull-off may therefore slide when the part is carried with the pole face vertical, or when the robot accelerates sideways.

### Sizing and Selection

#### Step-by-Step Procedure

1. **Define the workpiece**: material, thickness, surface finish and coating, flatness, mass, center of gravity, holes and cutouts, and temperature.
2. **Define the handling case**: horizontal pick (pull-off), vertical or side carry (shear), tilted, and acceleration profile.
3. **Choose safety factors** using the applicable standards and a risk assessment.
4. **Compute the required pull force** for the loading case.
5. **Select a gripper size and pole configuration** whose derated holding force (for the real material, thickness, and air gap) meets the requirement.
6. **Check thickness and saturation**, especially for sheet.
7. **Check torque and peel resistance** for offset centers of gravity and flexible parts.
8. **Check temperature, environment, and fail-safe behavior**.
9. **Validate** with measured pull-off and shear tests on real parts.

#### Required Force

For a face-on pull-off (the load acts along the pole normal):

$$F_{req,pull} = S \, m \, (g + a)$$

For a carry limited by friction (the load acts along the pole face):

$$F_{req,pull} = \frac{S \, m \, (g + a)}{\mu}$$

where $S$ is the safety factor, $m$ is the workpiece mass, $g$ is gravitational acceleration, and $a$ is the peak acceleration. [Inference] Many suppliers recommend safety factors of at least 2 to 3 for face lifting and higher for shear, but the values depend on risk, standards, and manufacturer ratings.

#### Worked Example

A 5 kg steel plate is picked by a robot with a peak acceleration of 3 m/s² and $S = 2$. The effective flux density is assumed to be 0.9 T, and the friction coefficient is 0.2.

For a face-on lift:

$$F_{req,pull} = 2 \times 5 \times (9.81 + 3) = 128.1\ \text{N}$$

For a side carry:

$$F_{req,pull} = \frac{128.1}{0.2} = 640.5\ \text{N}$$

The required pole area at 0.9 T follows from the pull-force equation:

$$A_p = \frac{2\mu_0 F}{B_g^2}$$

giving about 3.97 cm² for the face lift and about 19.87 cm² for the side carry. The side-carry case needs five times more force capacity, which is why designers avoid carrying parts with the pole face vertical when the geometry allows.

#### Python Sizing Helper

```python
import math

MU0 = 4 * math.pi * 1e-7


def pole_force_n(b_t, pole_area_m2):
    """Ideal pull force for flux density b_t over total pole contact area."""
    return b_t**2 * pole_area_m2 / (2 * MU0)


def gap_flux_density_t(br_t, mur, gap_m, mag_len_m, area_ratio=1.0):
    """Ideal magnet plus air-gap model, no leakage, no iron reluctance."""
    return br_t / (area_ratio + mur * gap_m / mag_len_m)


def br_at_temp_t(br_20_t, alpha_per_c, temp_c):
    """Reversible remanence change with temperature."""
    return br_20_t * (1 + alpha_per_c * (temp_c - 20))


def required_pull_n(mass_kg, accel_ms2, safety, mu=None, g=9.81):
    """Required pull force. If mu is given, the load is carried in shear."""
    f = safety * mass_kg * (g + accel_ms2)
    return f if mu is None else f / mu


def pole_area_cm2(force_n, b_t):
    """Pole contact area needed to produce force_n at flux density b_t."""
    return force_n * 2 * MU0 / b_t**2 * 1e4


def min_thickness_mm(b_t, pole_width_mm, b_sat_t):
    """Approximate minimum workpiece thickness to avoid saturation."""
    return b_t * pole_width_mm / b_sat_t


f0 = pole_force_n(1.3, 1e-4)
bg = gap_flux_density_t(1.3, 1.05, 0.0005, 0.003)
fg = pole_force_n(bg, 1e-4)
bt = br_at_temp_t(1.3, -0.0012, 80)
ft = pole_force_n(bt, 1e-4)

print(f"Ideal pole force (1.3 T, 1 cm^2): {f0:.1f} N")
print(f"Gap case: B = {bg:.3f} T, force = {fg:.1f} N ({fg / f0 * 100:.0f}% of ideal)")
print(f"80 C case: Br = {bt:.3f} T, force = {ft:.1f} N ({ft / f0 * 100:.0f}% of 20 C value)")

f_face = required_pull_n(5.0, 3.0, 2.0)
f_side = required_pull_n(5.0, 3.0, 2.0, mu=0.2)
print(f"Required pull, face lift: {f_face:.1f} N")
print(f"Required pull, side carry (mu = 0.2): {f_side:.1f} N")
print(f"Pole area needed at 0.9 T, face lift: {pole_area_cm2(f_face, 0.9):.2f} cm^2")
print(f"Pole area needed at 0.9 T, side carry: {pole_area_cm2(f_side, 0.9):.2f} cm^2")
print(f"Minimum workpiece thickness: {min_thickness_mm(0.9, 5.0, 1.8):.1f} mm")
```

**Output**



```
Ideal pole force (1.3 T, 1 cm^2): 67.2 N
Gap case: B = 1.106 T, force = 48.7 N (72% of ideal)
80 C case: Br = 1.206 T, force = 57.9 N (86% of 20 C value)
Required pull, face lift: 128.1 N
Required pull, side carry (mu = 0.2): 640.5 N
Pole area needed at 0.9 T, face lift: 3.97 cm^2
Pole area needed at 0.9 T, side carry: 19.87 cm^2
Minimum workpiece thickness: 2.5 mm
```

The helper provides first-order checks only. It does not model leakage flux, nonlinear steel permeability, or peel and torque effects, so measured data should replace its assumptions.

#### Specification Checklist

| Parameter | What to specify or check |
| --- | --- |
| Rated pull force | Conditions of the rating (material, thickness, flatness, air gap) |
| Derating curves | Force versus air gap, thickness, and material |
| Shear rating | Measured or rated friction-limited force |
| Pole configuration | Pole pitch, pole width, number of poles, shaped shoes |
| Switching mechanism | Rotary, slide, plunger, or fixed with stripper |
| Actuation | Air pressure range, electrical actuation, switching time |
| Residual force (OFF) | Value on the workpiece in question |
| State feedback | Position sensors, Hall sensors, or none |
| Fail-state | Behavior on loss of air or power |
| Temperature rating | Magnet and seal limits, and surface temperature of the workpiece |
| Ingress and corrosion protection | Housing material, sealing, coating |
| Mass and size | Payload budget of the robot and the access space |
| Stray field | Field strength at a stated distance, for sensors and safety |

### Pole Configuration and Pad Design

| Design element | Purpose | Notes |
| --- | --- | --- |
| **Large single pole pair** | High force on thick plate | Needs thickness above the saturation limit |
| **Fine-pitch multi-pole face** | Thin sheet, perforated sheet, laser blanks | Shallow flux penetration helps pick single sheets |
| **V-shaped or concave pole shoes** | Round bars, pipes, cylinders | Two-line contact, greater stability |
| **Convex or contoured pole shoes** | Concave parts, inside-radius picks | Part-specific |
| **Spring-loaded or articulated pole shoes** | Tilted or uneven surfaces | Reduces air gap, lowers stiffness |
| **Non-magnetic wear plates** | Protect poles, set a defined air gap | Reduces force, so account for it. Some are used to protect painted surfaces |
| **Ejector pins or stripper plates** | Positive release of sticky or residually magnetized parts | Must be non-magnetic or isolated from the field |
| **Locating pins or fences** | Position the part on the gripper and resist side loads | Reduces dependence on friction |
| **Hole-bridging poles** | Keep poles on solid material for perforated parts | Requires part-specific layout |

Housings and frames near the field should be non-magnetic (aluminum, austenitic stainless steel, or plastic), or they will shunt flux and attract chips. Use non-magnetic fasteners where they sit in the stray field.

### Handling Specific Workpieces

#### Sheet Metal and Blanks

- Use fine-pitch multi-pole magnets so flux penetrates only the top sheet or two.
- Avoid **double picks**. A stack of sheets lifted together can arise from flux leakage into the sheet below, and from sticking by oil. Common countermeasures are sheet separators (fanning magnets), air knives, force tuning, vacuum assist, and double-blank detection (ultrasonic, thickness, or weight).
- Keep the poles away from the sheet edge to limit peel and sagging.
- Use several magnets across large, flexible sheets to limit sag and flutter.

#### Stampings, Formed Parts, and Castings

- Shaped or articulated pole shoes can follow curved surfaces.
- Castings and forgings with rough scale have a large air gap, so size the gripper with a margin or use a gripper with deeper flux penetration.
- Hot forgings may exceed the magnet's temperature rating. Check the contact temperature, and consider SmCo or Alnico gripper designs or heat shields.

#### Bars, Tubes, and Round Parts

- Use V-shaped pole shoes to center the part and increase effective contact.
- Hold round parts with a perpendicular axis to resist rolling.
- Consider the effective contact length and the saturation of thin-wall tubes.

#### Small Parts and Fasteners

- A small part can be fully saturated by a strong magnet, so match the pole size to the part.
- Multiple small parts can stick together or attach to the sides of the gripper. Use a stripper and a feeding method that separates parts.

#### Oily and Wet Parts

- Pull-off force changes little, but friction (shear capacity) can fall sharply. Use positive locating features or avoid shear loads.

### Release, Residual Magnetism, and Demagnetization

Even after switching OFF, a workpiece may remain slightly magnetized, and a small residual force may persist. Both can cause parts to cling, attract swarf, or interfere with downstream processes.

| Issue | Cause | Mitigation |
| --- | --- | --- |
| **Residual force in OFF state** | Imperfect flux shorting inside the gripper | Specify a gripper with a low residual force, use a stripper, tune the release motion |
| **Residual magnetism in the workpiece** | Remanence retained by hardened or high-carbon steel | Demagnetize downstream where needed (AC decaying-field demagnetizer or tunnel) |
| **Welding arc blow** | Residual fields deflect the arc | Demagnetize before welding, or limit field exposure |
| **Swarf and chip attraction** | Magnetized parts attract ferrous fines | Clean the part, or demagnetize |
| **Sensor interference** | Residual fields disturb Hall, inductive, or compass-type sensors | Keep sensors clear, shield, or demagnetize |
| **Part stuck on the pole face** | Oil film, swarf, or surface adhesion, plus magnetic residual | Stripper, blow-off, or a controlled shake at release |

Demagnetizing involves exposing the part to an alternating field that is gradually reduced to zero. Check whether a downstream process (welding, machining, coating, measurement, or electronics) has a residual-field limit and test for it.

### Integration with Robots and Automation

#### Mounting and Compliance

- Mount the gripper on a **compliance or floating** unit when approach height varies or the surface is uneven, so the full pole face makes contact. Without full contact, force falls quickly.
- Provide **collision protection** at the tool flange. Magnetic force can also pull the tool toward ferrous fixtures.
- Keep ferrous structures, tool-changer parts, and fasteners away from the field, or use non-magnetic materials, to avoid shunting flux and picking up debris.
- Use non-magnetic cable guides and fittings near the gripper.

#### Actuation and Sensing

| Element | Notes |
| --- | --- |
| **Pneumatic actuation** | 5/2 or 3/2 valves with a regulated supply. Operating pressure range is given in the datasheet. Check the fail-state on pressure loss |
| **Electric or electro-mechanical actuation** | Motor or solenoid actuators, with position feedback |
| **ON and OFF position sensors** | Confirm the switch state before motion |
| **Hall or field sensors** | Detect a part by the change in the magnetic circuit [Inference]. Response depends on part material and geometry |
| **Inductive or proximity sensors** | Detect part presence at the pole face. Shield from the gripper's field |
| **Force or weight check** | Detect double sheets or missed pick |
| **Vision or position feedback** | Place the pole face on solid material away from holes and edges |

#### Typical Pick-and-Place Sequence

```mermaid
flowchart TD
    A["Approach part with gripper OFF"] --> B["Make contact, check full pole-face contact"]
    B --> C["Switch gripper ON"]
    C --> D{"ON state confirmed and part detected?"}
    D -- "No" --> E["Retry, reposition, or flag a fault"]
    D -- "Yes" --> F["Lift with acceleration profile within holding margin"]
    F --> G["Transfer to place position"]
    G --> H["Lower and touch the part to the target"]
    H --> I["Switch gripper OFF"]
    I --> J{"OFF state confirmed?"}
    J -- "No" --> K["Stop, alarm, check the actuator"]
    J -- "Yes" --> L["Retract, optionally use stripper or blow-off"]
```

Do not release a load until the gripper OFF state is physically confirmed and the part is supported. Do not lift until the ON state and the part-held condition are both confirmed.

#### Fail-State Behavior

The behavior on loss of air or power depends on the design. It may be self-latching (stays in the last state), spring-return to ON (holds, but cannot release), or spring-return to OFF (drops the load). Always verify the actual fail-state in the datasheet and include it in the risk assessment, particularly when personnel can be under or near the load.

### Safety and Regulatory Considerations

| Hazard | Cause | Mitigation |
| --- | --- | --- |
| **Dropped load** | Loss of holding force, wrong derating, air gap, power or air failure, wrong switch state | Adequate safety factors, state feedback, safe zones, mechanical backup, fail-state analysis |
| **Pinch and crush** | Strong attraction between the gripper and ferrous objects | Guards, procedures, non-magnetic tooling, warning labels |
| **Medical implants** | Strong static fields can affect pacemakers and other implants | Warning signs, exclusion zones, and field mapping. A field of 0.5 mT (5 gauss) is a commonly used reference line for implants, but follow local guidance |
| **Magnetic media and electronics** | Fields erase or disturb data storage and some sensors | Keep media and sensitive equipment at a safe distance |
| **Magnet fracture** | NdFeB is brittle and can shatter on impact | Enclosed housing, impact protection, inspection |
| **Handling of bare magnets** | Fingers pinched, magnets snapping together | Trained personnel, work with spacers |
| **Shipping** | Strong magnets are regulated as dangerous goods in air transport in some cases | Check carrier and regulatory rules |

Relevant frameworks include ISO 12100 (risk assessment), ISO 10218-1 and -2 (industrial robots and robot systems), and ISO/TS 15066 (collaborative operation) for robot integration. For lifting applications, standards such as EN 13155 (non-fixed load lifting attachments) and ASME B30.20 (below-the-hook lifting devices) address magnetic lifters. [Inference] The applicability of these documents depends on the product class and the jurisdiction, so verify requirements for your specific application.

### Environment and Reliability

| Condition | Effect | Mitigation |
| --- | --- | --- |
| **High temperature** | Reversible force loss, then irreversible loss above the grade limit, seal damage | Use high-temperature grades (SmCo or Alnico), heat shields, limited contact time |
| **Low temperature** | Slight force increase, but seal stiffening | Check seal ratings |
| **Moisture and corrosion** | NdFeB oxidizes and flakes if the coating is breached | Sealed housings, coated magnets, stainless pole shoes |
| **Coolant, oil, and chemicals** | Seal swelling, coating attack | Check compatibility |
| **Swarf and metal dust** | Accumulates on poles, adds air gap, jams moving parts | Wipers, covers, blow-off, regular cleaning |
| **Shock and vibration** | Chipping of brittle magnets, loosening of parts | Cushioned mounting, enclosed magnets |
| **Opposing fields (for example, from welding, induction, or other magnets)** | Partial demagnetization of low-coercivity magnets | Keep apart and check specifications |
| **Pole-face wear** | Rounded or pitted faces lower contact area | Replaceable wear plates, periodic inspection |

### Testing and Validation

| Test | Purpose | Method |
| --- | --- | --- |
| **Pull-off test** | Measure the real holding force | Force gauge on a real part, normal to the pole face |
| **Shear test** | Measure friction-limited capacity | Force gauge applied parallel to the pole face |
| **Force versus air gap** | Build a derating curve | Use calibrated non-magnetic shims |
| **Thickness series** | Find the saturation limit | Test sheets of several thicknesses |
| **Peel test** | Check edge lift behavior | Lift one edge, record the force |
| **Residual force (OFF)** | Check the release of light parts | Hang a calibrated weight or force gauge |
| **Switching time** | Check the cycle time | Record the actuator position or force |
| **Thermal test** | Check the force at the working temperature | Heat the part or tool and repeat the pull-off test |
| **Dynamic test** | Check against the real acceleration profile | Run the robot motion with the real or dummy part |
| **Field mapping** | Check the stray field | Gaussmeter map around the gripper |
| **Endurance** | Check wear and fatigue | Run many cycles with contamination |

Compare results with the datasheet rating and record the derating factors used in the design.

### Maintenance

- Keep pole faces clean, flat, and free of chips, burrs, and rust. Inspect for pitting and wear.
- Check housings, seals, and magnet coatings for cracks or corrosion.
- Check the actuator and its air supply: leaks, lubrication, and filters.
- Verify state sensors and any force or part-present signals.
- Measure holding force periodically with a pull tester and trend the result.
- Inspect fasteners and compliance elements.
- Replace wear plates, wipers, and seals on a schedule or by condition.
- Store spare magnets and grippers away from ferrous objects and electronics, with spacers.
- Maintain a log of force checks, faults, and repairs.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Part not held or weak hold | Air gap, thin or non-ferrous material, saturation, wrong gripper state | Clean surface, check material and thickness, use finer poles, confirm ON state |
| Part slips during motion | Friction-limited shear, oil on surface, high acceleration | Reduce acceleration, add locating features, use a larger gripper, use a higher-friction pad if compatible |
| Part peels at the edge | Pole too near the edge, flexible sheet | Reposition poles, add more magnets, add support |
| Two sheets lifted | Flux leakage, oil sticking, wrong pole pitch | Use fine-pole magnets, separators, air knives, or double-blank detection |
| Part sticks after OFF | Residual force or magnetization, oil film | Use a stripper, demagnetize, blow-off, pick a lower-residual gripper |
| Gripper picks up swarf | Pole face exposed to chips | Add covers or wipers, clean regularly |
| Force falls over time | Heat exposure, wear, coating failure, contamination | Check temperature, replace the magnet or gripper, clean |
| ON or OFF sensor not responding | Actuator fault, sensor misalignment, stray field | Check air and wiring, adjust the sensor, shield or relocate |
| Gripper attracted to the robot or fixtures | Ferrous tooling near the field | Use non-magnetic materials, increase the distance |
| Sensors give false readings | Stray field effect | Move, shield, or select field-immune sensors |
| Magnet cracks or chips | Impact, thermal shock, brittle material | Replace the unit, add impact protection |
| Unexpected release or drop | Loss of air or power, fail-state, state error | Review the fail-state design, add state feedback, add a safe-zone strategy |

### Alternatives and Complementary Approaches

- **Electromagnetic grippers** give controllable on and off switching and adjustable force, but need continuous power to hold and generate heat.
- **Electropermanent magnet grippers** keep their state without power and switch with a current pulse.
- **Vacuum grippers** handle non-ferrous materials such as aluminum, stainless steel, glass, and plastics, but need a sealable surface.
- **Mechanical grippers and clamps** give positive-lock holding of parts with features, and do not depend on material.
- **Hybrid magnetic and vacuum or magnetic and mechanical grippers** add redundancy for safety-critical loads.
- **Needle and Bernoulli grippers** suit non-ferrous, delicate, or porous materials.

**Conclusion**

Permanent magnet grippers hold ferromagnetic workpieces with high force density, no continuous power, and tolerance of surfaces that defeat suction. Their performance is governed by flux density, pole contact area, and the magnetic circuit formed with the workpiece, so material, thickness, air gap, surface condition, temperature, and load direction can change holding force by large factors from the catalog rating. Switchable designs solve the release problem by shorting the flux inside the housing, while fixed magnets rely on strippers. Reliable use depends on proper derating, fine-pole designs for thin sheet, attention to residual magnetism and swarf, state feedback, and a clear understanding of the fail-state. Because stray fields are hazardous and loss of holding force can drop a load, designs should follow a documented risk assessment, applicable standards, and validation on real parts, with all values confirmed against manufacturer data.

**Related Topics**

- Electromagnetic grippers and holding-force control
- Electropermanent magnet grippers
- Magnetic circuit design and finite element field analysis
- Thin sheet handling, destacking, and double-blank detection
- Residual magnetism and demagnetization
- Vacuum grippers for non-ferrous materials
- Compliance devices and collision protection for end-effectors
- Gripper state sensing and grip verification
- Safety standards for robot end-effectors (ISO 10218, ISO/TS 15066)