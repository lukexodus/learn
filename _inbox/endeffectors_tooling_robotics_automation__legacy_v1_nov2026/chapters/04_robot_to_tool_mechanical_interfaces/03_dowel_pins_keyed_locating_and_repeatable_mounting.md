## Dowel Pins, Keyed Locating, and Repeatable Mounting


In robot tooling, **locating** and **clamping** are separate jobs. Clamping (bolts, cams, ball-lock mechanisms) pulls two parts together and generates friction. Locating (dowel pins, keys, spigots, kinematic seats) decides where the parts sit relative to each other. A tool that is correctly clamped but poorly located will slip into a slightly different pose after each removal and reinstallation. Those pose changes show up as a shifted tool center point (TCP), wasted calibration effort, and poor tool-change repeatability. This article covers how dowel pins, keys, and kinematic geometries are selected, fitted, analyzed, and verified so that an end-effector returns to the same pose every time it is mounted.

**Key Points**

- **Accuracy** is how close a mounted tool sits to its nominal pose. **Repeatability** is how closely it returns to the same pose after each remount. Repeatable mounting is mostly about repeatability.
- Bolts clamp and pins locate. Do not ask clearance-hole bolts to locate.
- Constrain each degree of freedom once. Redundant locating features cause binding, wear, and unpredictable seating.
- Fit class, hole position tolerance, contamination control, and wear dominate real-world repeatability.

### Degrees of Freedom and Exact Constraint

A rigid body has six degrees of freedom (DOF): three translations and three rotations. A mounting scheme is **exactly constrained** when it removes all six with six independent constraints, with no redundancy:

$$N_{redundant} = N_{constraints} - 6$$

A positive $N_{redundant}$ means over-constraint. The geometry then depends on manufacturing errors that fight each other, so the part may bind, seat differently each time, or distort.

A standard flat-face mounting scheme uses these constraints:

| Feature | DOF removed | Cumulative |
| --- | --- | --- |
| Flat mounting face (planar contact) | Translation along the face normal, and two tilts (3 DOF) | 3 |
| Round pin in a round hole | Two translations in the face plane (2 DOF) | 5 |
| Diamond (relieved) pin or keyed slot | Rotation about the face normal (1 DOF) | 6 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 290" width="640" height="290" role="img" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-weight="bold" font-size="13" fill="currentColor">Two-Pin Locating: Round Pin and Diamond Pin, Top View (svg_diagram)</text>
<rect x="40" y="50" width="560" height="150" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="125" x2="490" y2="125" stroke="currentColor" stroke-width="1" stroke-dasharray="8 4" />
<circle cx="150" cy="125" r="27" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="150" cy="125" r="24" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1" />
<circle cx="490" cy="125" r="27" fill="none" stroke="currentColor" stroke-width="1.5" />
<path d="M 478 104.2 A 24 24 0 0 1 502 104.2 L 502 145.8 A 24 24 0 0 1 478 145.8 Z" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1" />
<text x="320" y="115" text-anchor="middle" fill="currentColor">L = center distance</text>
<text x="150" y="182" text-anchor="middle" fill="currentColor">Round pin</text>
<text x="490" y="182" text-anchor="middle" fill="currentColor">Diamond pin</text>
<text x="320" y="226" text-anchor="middle" fill="currentColor">Round pin: removes X and Y translation (2 DOF)</text>
<text x="320" y="246" text-anchor="middle" fill="currentColor">Diamond pin: removes rotation about Z (1 DOF); flats relieve center-distance error</text>
<text x="320" y="266" text-anchor="middle" fill="currentColor">Mounting face removes Z translation and X/Y tilt (3 DOF). Clearances exaggerated; schematic only.</text>
</svg>

If the second pin were also a full round pin, it would constrain the line-of-centers direction a second time. Any error in the center distance between the two holes, plus thermal growth, would then be forced into the parts as stress or clearance loss. The diamond pin removes only the direction perpendicular to the line of centers, so it adds no redundancy.

```mermaid
flowchart TD
    A["Mounting face contact<br/>3 DOF removed"] --> B["Round pin<br/>2 DOF removed"]
    B --> C{"Second locating feature"}
    C --> D["Diamond pin"]
    C --> E["Keyed slot"]
    C --> F["Spigot plus offset pin"]
    D --> G["6 DOF constrained<br/>exact constraint"]
    E --> G
    F --> G
```

### Dowel Pins

#### Pin Types and Standards

| Type | Typical standard | Notes |
| --- | --- | --- |
| Hardened, ground, plain | ISO 8734 | Through-hardened, case-hardened, and stainless variants; ground to m6 |
| Unhardened, plain | ISO 2338 | Available in m6 or h8 tolerance |
| Internally threaded (pull dowel), unhardened | ISO 8733 | For blind holes, with an extraction thread |
| Internally threaded (pull dowel), hardened | ISO 8735 | For blind holes, with an extraction thread |
| Tapered pin | ISO 2339 | Self-seating; used for retention more than for repeatable relocation |
| Spring (slotted) pin | ISO 8752 | Not a precision locating element; tolerates loose holes |

ISO 8734 covers diameters from 1 to 20 mm in through-hardened, case-hardened, and martensitic stainless versions, all ground to m6, and ISO 8733 and ISO 8735 correspond to the unhardened and hardened DIN 7979 types respectively. DIN 6325 hardened pins are practically interchangeable with ISO 8734, and ISO 2338 pins match DIN 7 apart from having chamfered rather than rounded ends. [unl](https://run.unl.pt/bitstreams/cf407613-e053-4c75-aca5-980dc940cc6c/download)[mcmaster](https://www.mcmaster.com/dowel-pins/diameter~2-5mm/)

The m6 tolerance is a plus-side band, so a pin is slightly larger than nominal. It is normally used for interference fits, while minus-side ranges such as h7 and h8 are also offered. [unl](https://run.unl.pt/bitstreams/cf407613-e053-4c75-aca5-980dc940cc6c/download)

#### Fits for Locating Pins

The pin-and-hole fit sets how much play remains in the locating joint. Typical choices for a nominal Ø6 mm pin follow the ISO 286 limits system (values in µm; verify against the current tables for other sizes):

| Role | Pin | Hole | Fit result (Ø6 example) |
| --- | --- | --- | --- |
| Retained side (pin stays put) | m6: +4 to +12 | P7: −20 to −8 | Interference 12 to 32 |
| Locating side, removable | m6: +4 to +12 | H7: 0 to +12 | Transition: 8 clearance to 12 interference |
| Locating side, easy and frequent removal | h6 ground: 0 to −8 | H7: 0 to +12 | Clearance 0 to 20 |
| Loose, non-locating relief | Any | Pin Ø + 25 to 60 µm | Free; provides no repeatable location |

A common supplier hole guide for interference fits makes the hole smaller than the pin by about 5 µm in hardened steel, 25 µm in mild steel, and 35 µm in aluminum or brass, and for loose clearance it makes the hole 25 to 60 µm larger than the pin. [unl](https://run.unl.pt/bitstreams/cf407613-e053-4c75-aca5-980dc940cc6c/download)

For a Ø6 H7 hole and m6 pin, the worst-case limits are:

$$c_{max} = D_{hole,max} - d_{pin,min} = 12 - 4 = 8\ \mu m$$



$$i_{max} = d_{pin,max} - D_{hole,min} = 12 - 0 = 12\ \mu m$$

An H7 hole therefore does not guarantee a press fit, which is why the retained side of a pinned joint often uses a tighter hole class such as P7. The ISO 9409-1 robot tool flange (the standardized flat interface at the end of a robot arm, defined by a pitch circle, threaded holes, a centering feature, and a dowel pin hole) uses this same idea in its common 50-4-M6 form: a 50 mm pitch circle with M6 threads and an H7 indexing hole for a 6 mm dowel pin. [robotiq](https://assets.robotiq.com/website-assets/support_documents/document/online/FT_Sensor_Instruction_Manual_Web_20190322.zip/FT_Sensor_Instruction_Manual_Web/Content/Specifications.htm)

#### Shear and Bearing Capacity

Locating pins are not intended to carry routine process loads. The preload of the clamping bolts carries those through friction. The pins engage when a lateral shock, collision, or overload exceeds the friction capacity and the clearance has closed.

For an M6 joint tightened to 9 N·m, the preload per bolt using a nut factor $K \approx 0.2$ is:

$$F_i = \frac{T}{K\,d} = \frac{9}{0.2 \times 0.006} = 7500\ \text{N}$$

With four bolts and a friction coefficient $\mu = 0.15$, the lateral load carried by friction alone is about $4 \times 7500 \times 0.15 = 4500$ N. Beyond that, the pin begins to carry load.

A pin at a joint interface acts in single shear:

$$F_s = \tau_u\,\frac{\pi d^2}{4}$$

For a Ø6 hardened pin with an assumed ultimate shear strength of $\tau_u \approx 500$ MPa [Inference, estimated from catalog breaking-load ratings and varying with material and hardness]:

$$F_s \approx 500 \times 28.3 \approx 14.1\ \text{kN}$$

With a safety factor of 4, the allowable load is about 3.5 kN. The bearing stress on an aluminum hole with 9 mm of engagement is:

$$\sigma_b = \frac{F}{d\,l_e} = \frac{3500}{6 \times 9} \approx 65\ \text{MPa}$$

Compare this value with the bearing allowable of the actual aluminum alloy and temper, particularly under repeated shock.

#### Engagement, Installation, and Removal

- **Engagement depth:** A common guideline is about 1.5 × diameter in steel and about 2 × diameter in aluminum for the retained side, and about 1 to 1.5 × diameter into the mating part [Inference]. Add a lead-in chamfer on the mating hole and a small chamfer or radius on the pin tip.
- **Blind holes:** A pin driven into a blind hole compresses trapped air. A flat ground along the full pin length is recommended so the pin is not forced back out by air pressure. Hardened internally threaded pins of the DIN 7979 type combine a centering step at the pin end with a flat that relieves trapped air, and in an H7 hole they produce a transition fit. [torqbolt](https://mail.torqbolt.com/dowel-pin-manufacturers-suppliers-india)[reiman](https://reiman.pt/pub/media/technical_data/GANTER/datasheets/DIN%207979.pdf)
- **Removal in blind holes:** Use pull dowels with an internal thread, so extraction uses a puller instead of damaging the part.
- **Driving the pin:** A supplier cautions against striking a hardened pin with a steel hammer, because the head can mushroom and chips can fly; use a soft-faced mallet or an arbor press. [sunhyings](https://sunhyings.com/?p=10697)
- **Soft host materials:** Repeated pin insertion wears aluminum holes. Press in a hardened steel bushing or insert for frequently swapped interfaces.
- **Match-drilling:** For the best alignment, drill and ream the pin holes in both parts together while they are held in the correct relationship, then keep the parts as a matched set.

### The Diamond (Relieved) Pin

A diamond pin is a round pin with two flats ground on the sides that lie along the line of centers. It leaves two narrow cylindrical lands that contact the hole in the direction perpendicular to that line.

If the pin's width along the line of centers is $w$, the hole's minimum diameter is $D_{h,min}$, and $\Delta$ is the total possible center-distance error (hole positions on both parts plus thermal growth), the pin must clear the hole when everything is at its worst:

$$w \le D_{h,min} - 2\Delta$$

For the lands to keep contacting the hole when the centers are offset by $\Delta$, the land must also extend at least that far from the pin axis:

$$\frac{w}{2} \ge \Delta$$

**Example**

A Ø6.000 mm minimum hole with $\Delta = 0.05$ mm of worst-case center-distance error:

$$w \le 6.000 - 2(0.05) = 5.90\ \text{mm}$$

A practical relief width would be a little smaller, for example 5.8 mm, to leave margin [Inference]. Make sure the land is wide enough to cover $\pm\Delta$ and that its perpendicular fit is still a close H7-type fit.

#### Thermal Mismatch

Plates of different materials grow by different amounts with temperature. For a 100 mm center distance and a 20 K temperature change, with $\alpha_{Al} \approx 23 \times 10^{-6}$ per K and $\alpha_{steel} \approx 12 \times 10^{-6}$ per K:

$$\Delta L_{Al} = 23\times10^{-6} \times 100 \times 20 \approx 0.046\ \text{mm}$$



$$\Delta L_{steel} = 12\times10^{-6} \times 100 \times 20 = 0.024\ \text{mm}$$

The 0.022 mm mismatch is larger than a typical locating-fit clearance of a few micrometers. Two round pins would bind. A round pin plus a diamond pin lets the center distance float safely.

### Rotational Repeatability from Pin Clearance

The clearance in the pin used to resist rotation limits angular repeatability. For clearance $c$ at lever arm $L$ from the axis of rotation:

$$\Delta\theta \approx \frac{c}{L}$$

For Ø6 H7/m6 with $c_{max} = 8$ µm:

| Layout | Lever arm | $\Delta\theta$ | Tip error at 300 mm |
| --- | --- | --- | --- |
| Round pin plus diamond pin, 100 mm apart | $L = 100$ mm | $8.0\times10^{-5}$ rad (0.0046°) | 0.024 mm |
| Single pin on a 25 mm radius (flange with centering spigot) | $L = 25$ mm | $3.2\times10^{-4}$ rad (0.0183°) | 0.096 mm |

A widely spaced pin pair gives a longer lever and better angular repeatability than a single pin on a small flange. A single-pin flange is a compromise that gives adequate orientation for many tools, but orientation-sensitive tools (cameras, laser heads, long probes) magnify the error with distance.

### Keyed Locating

A key is a prismatic element that fits into a slot (keyway). Seated against a plane, a long key removes two DOF: translation perpendicular to its side faces, and rotation about the face normal. Translation along the key remains free, so it must be constrained separately (by a pin, a stop, or another key at a different orientation).

#### Key Types in Tooling

| Key style | Typical use | Notes |
| --- | --- | --- |
| Parallel key (shaft/hub style, for example ISO 773 or DIN 6885 types) | Tool-to-shaft torque transfer in rotary tools | Fits are by key and slot width classes; tight fits are used for reversing loads |
| Precision fixture key or tenon in a slot | Plate-to-plate orientation | Often a ground key in an H7 slot with a sliding fit |
| Clocking or orientation key | Flange or tool-changer orientation | Prevents wrong-way mounting; may have a different spacing than pin patterns |
| Offset or coded pin and slot | Poka-yoke (error prevention) | Makes incorrect orientation or tool impossible |

For shaft-and-hub keys, the common standard classes use h9 key widths with N9 or P9 keyways, but check the current standard when you design a rotary interface [Unverified for any specific design]. For plate-to-plate fixture keys, use a ground key and slot with a close sliding fit.

#### Rotation Error from a Keyed Slot

The key's clearance $c$ across its width over its engaged length $L_k$ gives:

$$\Delta\theta \approx \frac{c}{L_k}$$

For $c = 0.02$ mm and $L_k = 40$ mm:

$$\Delta\theta = \frac{0.02}{40} = 5\times10^{-4}\ \text{rad} \approx 0.029^\circ$$

Longer keys, tighter fits, and wider spacing all improve repeatability. A key whose length is only a few multiples of its width provides much less angular constraint than a pin pair spaced across the whole interface.

#### Key Design Rules

1. Choose a key length of at least about three times its width so the rotation constraint is meaningful [Inference].
2. Locate the key from the same datum features as the pins or centering feature, so the tolerances do not add up needlessly.
3. Use a hardened key or insert in soft aluminum slots to resist wear and burring.
4. Fix the key to one part (screws or press fit) and make it a sliding fit in the other part.
5. Add a lead-in chamfer, so misalignment during mounting does not cause jamming.
6. Do not combine a long key with two close-fitting pins unless one of them is relieved, as that would over-constrain the joint.

### Kinematic and Quasi-Kinematic Mounting

A **kinematic coupling** achieves exact constraint by using six well-defined point contacts. A common implementation is the Maxwell coupling, with three balls on one part seating into three V-grooves on the other. Each ball contacts its groove at two points, giving six contacts in total.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 340" width="520" height="340" role="img" font-family="sans-serif" font-size="12">
<text x="260" y="20" text-anchor="middle" font-weight="bold" font-size="13" fill="currentColor">Maxwell Three-Groove Kinematic Coupling, Top View (svg_diagram)</text>
<polygon points="260,70 173.4,220 346.6,220" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<line x1="260" y1="105" x2="260" y2="38" stroke="currentColor" stroke-width="3" />
<line x1="208" y1="200" x2="139" y2="240" stroke="currentColor" stroke-width="3" />
<line x1="312" y1="200" x2="381" y2="240" stroke="currentColor" stroke-width="3" />
<circle cx="260" cy="70" r="14" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<circle cx="173.4" cy="220" r="14" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<circle cx="346.6" cy="220" r="14" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<line x1="250" y1="170" x2="270" y2="170" stroke="currentColor" stroke-width="0.8" />
<line x1="260" y1="160" x2="260" y2="180" stroke="currentColor" stroke-width="0.8" />
<text x="282" y="74" fill="currentColor">Ball 1</text>
<text x="120" y="262" fill="currentColor">Ball 2</text>
<text x="372" y="262" fill="currentColor">Ball 3</text>
<text x="260" y="296" text-anchor="middle" fill="currentColor">Thick lines: V-groove axes, oriented radially toward the center</text>
<text x="260" y="316" text-anchor="middle" fill="currentColor">3 balls x 2 contacts = 6 constraints (exact constraint). Schematic only.</text>
</svg>

#### Contact Behavior

The contact between a ball and a groove flank behaves like a Hertzian sphere-on-plane contact. The contact radius $a$ and peak pressure $p_{max}$ for a sphere of radius $R$ under load $F$ are:

$$a = \left(\frac{3FR}{4E^*}\right)^{1/3}, \qquad p_{max} = \frac{3F}{2\pi a^2}, \qquad \delta = \frac{a^2}{R}$$



$$\frac{1}{E^*} = \frac{1-\nu_1^2}{E_1} + \frac{1-\nu_2^2}{E_2}$$

For two steel bodies ($E = 210$ GPa, $\nu = 0.3$), a 6 mm radius ball, and a 100 N contact load, $a \approx 0.157$ mm, $p_{max} \approx 1.93$ GPa, and the elastic approach is about 4.1 µm. This level of stress is acceptable for hardened bearing-grade steel but not for aluminum, so kinematic seats use hardened steel, ceramic, or carbide.

#### Trade-offs

| Property | Kinematic coupling | Pin and face (pinned joint) |
| --- | --- | --- |
| Typical repeatability | Sub-micrometer to a few micrometers in controlled conditions [Inference] | Several to tens of micrometers |
| Stiffness | Lower; limited by point-contact stiffness | High; large face contact |
| Load capacity | Limited by contact stress | Limited by bolts and pins |
| Contamination sensitivity | High; small debris disturbs a point contact | Moderate |
| Cost and complexity | Higher; hardened, ground components | Lower |

Repeatability in a kinematic coupling is mostly limited by friction at the contacts. A higher preload reduces sensitivity to external disturbances, but increases friction hysteresis and contact stress. Low-friction, smooth, hard surfaces and a deliberate seating motion help.

#### Quasi-Kinematic and Tool Changer Practice

Robot tool changers usually use a hybrid. Locking balls or cams pull the tool plate onto a master plate, while precision pins, cones, or tapered features align it. Conical or tapered locating features self-center and tolerate small misalignments during mating, while still ending in a well-defined seated position. Repeatability figures for commercial tool changers are vendor-specific and depend on payload class, wear, and contamination, so use the manufacturer's datasheet.

### Choosing a Locating Strategy

```mermaid
flowchart TD
    Q1{"How often is the<br/>tool remounted?"} -- "Rarely" --> A["Dowel pins in H7 holes,<br/>press-fit on one side"]
    Q1 -- "Frequently" --> Q2{"Required repeatability?"}
    Q2 -- "Tens of micrometers" --> B["Round plus diamond pin,<br/>ground pins with hardened bushings"]
    Q2 -- "Few micrometers" --> C["Precision pins with conical<br/>lead-ins, or a tool changer"]
    Q2 -- "Sub-micrometer to micrometer" --> D["Kinematic coupling,<br/>controlled environment"]
    A --> E["Add poka-yoke key or<br/>offset pin if orientation matters"]
    B --> E
    C --> E
    D --> E
```

| Method | Typical repeatability [Inference] | Strengths | Limits |
| --- | --- | --- | --- |
| Screws only, clearance holes | Roughly 50 to 500 µm | Cheap | Not a locating method |
| Spigot plus single pin (flange style) | Roughly 10 to 30 µm | Standard flange interface | Lever arm for rotation is short |
| Two pins (round plus diamond) | Roughly 5 to 20 µm | Wide lever, simple | Needs accurate hole positions |
| Keyed slot, sliding fit | Roughly 10 to 50 µm | Robust, good against torque | Needs a second DOF constraint |
| Tool changer with locating pins | Vendor-specific, commonly tens of micrometers | Automatic, fast | Wear, contamination, cost |
| Kinematic coupling | Roughly 0.1 to 2 µm in ideal conditions | Highest repeatability | Lower stiffness, sensitive to dirt |

These ranges are broad rules of thumb and vary with materials, surface finish, preload, contamination, and wear.

### Error Budget for Repeatable Mounting

The pose error after each remount combines several mostly independent contributions. A root-sum-square estimate for independent random errors is:

$$\sigma_{total} = \sqrt{\sum_i \sigma_i^2}$$

Sources include:

- Clearance play in pins and keys.
- Debris on faces, pins, or in holes.
- Wear of pins, bushings, and keyway edges.
- Seating variation from bolt tightening sequence and torque.
- Burrs, dents, and raised edges around holes.
- Thermal growth between mounts.
- Elastic deflection from clamp force or process loads.

Fixed offsets, such as a systematic hole position error, shift the nominal pose but do not affect repeatability. They can be calibrated out in the controller, whereas random variation cannot.

### Practical Example: Fit Limits, Rotation Play, and Error Budget

The script below computes ISO 286 H7/m6 fit limits for common pin diameters, the rotation play of two layouts, an RSS repeatability estimate, and a Hertzian contact check. The tolerance values correspond to the ISO 286 size ranges up to 18 mm. Confirm values against the current standard before using them in a design.

```python
import math

# ISO 286 values in micrometers per size range (upper limit, inclusive):
# (IT7 width for H7, m6 lower deviation, m6 upper deviation)
ISO286 = {
    3:  (10, 2, 8),
    6:  (12, 4, 12),
    10: (15, 6, 15),
    18: (18, 7, 18),
}

def fit_limits(d_mm):
    for upper, (it7, m_lo, m_hi) in ISO286.items():
        if d_mm <= upper:
            return {"clearance_max": it7 - m_lo, "interference_max": m_hi}
    raise ValueError("Diameter outside table range")

def angular_play(clearance_um, lever_mm):
    return (clearance_um / 1000.0) / lever_mm  # radians

def hertz_sphere_plane(F, R, E1=210e9, E2=210e9, nu1=0.3, nu2=0.3):
    e_star = 1.0 / ((1 - nu1**2) / E1 + (1 - nu2**2) / E2)
    a = (3 * F * R / (4 * e_star)) ** (1.0 / 3.0)
    p_max = 3 * F / (2 * math.pi * a**2)
    delta = a**2 / R
    return a, p_max, delta

print("H7/m6 fit limits")
for d in (3, 6, 8, 10, 12):
    f = fit_limits(d)
    print(f"d={d} mm: max clearance {f['clearance_max']} um, "
          f"max interference {f['interference_max']} um")

c = fit_limits(6)["clearance_max"]
print("\nRotation play, 6 mm H7/m6")
for label, lever in (("Round + diamond pair, L = 100 mm", 100.0),
                     ("Single pin at r = 25 mm", 25.0)):
    th = angular_play(c, lever)
    print(f"{label}: {th:.2e} rad = {math.degrees(th):.4f} deg, "
          f"tip error at 300 mm = {th * 300:.3f} mm")

contrib = {"pin clearance": 4.0, "debris / wear": 3.0,
           "seating / preload": 2.0, "thermal": 2.0}
rss = math.sqrt(sum(v**2 for v in contrib.values()))
print(f"\nRSS repeatability estimate: +/-{rss:.2f} um")

a, p, delta = hertz_sphere_plane(F=100.0, R=0.006)
print(f"Hertz contact (R=6 mm ball, F=100 N): a={a * 1e3:.3f} mm, "
      f"p_max={p / 1e9:.2f} GPa, approach={delta * 1e6:.2f} um")
```

**Output**

```plaintext
H7/m6 fit limits
d=3 mm: max clearance 8 um, max interference 8 um
d=6 mm: max clearance 8 um, max interference 12 um
d=8 mm: max clearance 9 um, max interference 15 um
d=10 mm: max clearance 9 um, max interference 15 um
d=12 mm: max clearance 11 um, max interference 18 um

Rotation play, 6 mm H7/m6
Round + diamond pair, L = 100 mm: 8.00e-05 rad = 0.0046 deg, tip error at 300 mm = 0.024 mm
Single pin at r = 25 mm: 3.20e-04 rad = 0.0183 deg, tip error at 300 mm = 0.096 mm

RSS repeatability estimate: +/-5.74 um
Hertz contact (R=6 mm ball, F=100 N): a=0.157 mm, p_max=1.93 GPa, approach=4.13 um
```

The error-budget contributions are illustrative half-ranges chosen for the example [Inference], not measured data.

### Assembly and Seating Procedure

1. Inspect and clean all faces, pins, and holes. Remove oil film, chips, and dust with a lint-free wipe and, where permitted, a solvent. Do not blow chips into holes.
2. Check pins for burrs, mushrooming, and wear. Check holes with a go/no-go plug gauge or pin gauge where critical.
3. Engage the locating features first (spigot, pins, keys) without applying clamp force, and ensure the parts slide into contact without forcing.
4. Install the screws finger-tight, then tighten in a cross pattern in two or three passes to the specified torque.
5. Verify seating. If the face is not in full contact, loosen and reseat instead of tightening further.
6. Mark screws with a torque stripe so loosening can be spotted during maintenance.
7. For mounts changed often, record the pin and hole inspection date and replace pins on a wear schedule.

### Verification Testing

A remount repeatability test is the most direct check:

1. Fix a dial indicator, touch probe, or laser tracker target so it can measure a defined point on the tool, or measure the TCP with the robot.
2. Mount the tool, measure, then remove and remount. Repeat for $N$ cycles (for example 20 or more).
3. For each axis, compute the sample standard deviation:

$$s = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(x_i - \bar{x})^2}$$

4. Report repeatability as a multiple of the standard deviation (for example $\pm 3s$) or as the observed range. State which one you use.

Test under realistic conditions: with typical contamination, representative torque, a warmed-up robot, and without cleaning between every cycle if that matches production practice. Trends in the data over many cycles reveal wear.

### Design Rules and Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Two round pins in parts that differ in thermal expansion | Binding, stress, loss of repeatability | Use a round pin plus a diamond pin |
| Locating with clearance-hole bolts | Tool shifts after remounting | Add dowel pins, keys, or a spigot |
| Pins pressed directly into soft aluminum for frequent swaps | Hole wear, growing play | Use hardened bushings or inserts |
| Pin hole position tolerance too loose | Interference or play, even with correct fits | Hold both hole positions to the tightest practical tolerance, preferably machined from common datums |
| No air relief or extraction thread in blind holes | Pins pop out or cannot be removed | Use ground flats and pull dowels |
| Short key with a long mating slot | Poor rotation control | Increase key length or add a second locating feature |
| Burrs and dirt on faces or in holes | Poor seating, shifting TCP | Deburr, add lead-in chamfers, define a cleaning step |
| Striking hardened pins with a steel hammer | Mushroomed heads, chips | Use an arbor press or soft mallet |
| Not recalibrating TCP after a design change to a mount | Wrong tool pose | Re-measure TCP and verify with a remount test |
| Over-constraining with a key plus two close-fit pins | Binding or unpredictable seating | Constrain each DOF once |

### Design Checklist

- All six DOF are constrained once, with no redundancy
- Round pin plus diamond pin, or a keyed slot, used to control rotation
- Pin fit classes chosen for the retained side and the locating side
- Pin and hole materials appropriate; bushings used in soft hosts
- Blind holes vented or fitted with pull dowels
- Hole positions toleranced from common datums
- Lead-in chamfers and a defined assembly motion
- Pin shear and hole bearing loads checked for shock and collision cases
- Thermal mismatch evaluated
- Poka-yoke feature added where wrong-way mounting is possible
- Repeatability test plan and wear inspection interval defined

**Conclusion**

Repeatable tool mounting depends on separating location from clamping and on constraining each degree of freedom exactly once. Dowel pins in carefully chosen fits, relieved pins or keys for rotation, and, when the application demands it, kinematic seats give predictable seating pose after pose. Fit class, hole position, wear, and contamination determine whether the nominal design performance is achieved in production. The numerical values here are indicative and vary with actual materials, fits, and conditions, so verify them against the applicable standards and test the real assembly.

**Related Topics**

- ISO 9409-1 robot mounting flange pin and centering details
- Adapter plate and spacer design
- Bolted joint analysis and preload control
- Robotic tool changers and their locating mechanisms
- Hole machining, reaming, and jig boring for pin holes
- GD&T datum schemes for locating features
- Kinematic coupling design and Hertzian contact analysis
- TCP calibration and tool-change compensation
- Wear, contamination control, and maintenance of locating interfaces