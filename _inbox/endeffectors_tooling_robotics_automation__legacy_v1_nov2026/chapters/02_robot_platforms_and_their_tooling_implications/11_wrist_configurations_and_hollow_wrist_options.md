## Wrist Configurations and Hollow Wrist Options


### Overview

The **wrist** of a robot is the group of axes between the forearm and the tool flange. Its job is to **orient** the end effector, while the larger arm axes position it. The way these axes are arranged (the **wrist configuration**) determines the dexterity of the tool, the singularities the robot suffers from, how much of the tool's load the wrist can carry, and, importantly for tooling, **how cables, hoses, and process media reach the end effector**.

A **hollow wrist** (also called a through-wrist, hollow-bore wrist, or hollow forearm design) has an internal passage through one or more wrist axes. Dress-pack elements such as power cables, signal cables, air lines, vacuum hoses, water lines, welding wire, and fiber can run inside the robot rather than being draped over its outside. A **flange** is the mechanical interface at the end of the wrist, commonly dimensioned per ISO 9409-1.

**Key Points**

- A wrist configuration is defined by how many rotary axes it has, their intersection geometry, and their order along the kinematic chain.
- Most 6-axis industrial robots use a **spherical (three-roll or roll-pitch-roll) wrist** whose three axes intersect at a single point. This simplifies inverse kinematics and decouples position from orientation.
- Collaborative robots commonly use **offset (non-spherical) wrists** made of three modular rotary joints. They are compact and cost-effective but give up analytical simplicity in some cases.
- Hollow wrists protect dress packs, reduce cable snagging and wear, and make tool orientation more predictable around the flange. They also tend to widen the wrist, add mass, and limit the choice of reducers.
- Hollow wrist bores, flange hole sizes, and media pass-through ports are manufacturer-specific, so always confirm the real values against the data sheet.
- Tool rotation range (continuous or limited) is a key constraint for tooling that carries cables, vacuum lines, or rotary unions.

### Terminology

| Term | Meaning |
| --- | --- |
| **Wrist center (wrist point)** | The point where the wrist axes intersect in a spherical wrist. Position of this point is determined by the first three axes. |
| **Spherical wrist** | A wrist whose three rotation axes intersect at one point. |
| **Offset wrist** | A wrist whose axes do not intersect, with link offsets between joints. |
| **Roll joint** | A joint whose rotation axis lies along the link it connects (twisting). |
| **Pitch / bend joint** | A joint whose rotation axis is perpendicular to the link (bending). |
| **Hollow bore** | A through passage in a joint, a gear, or a shaft, used to carry media. |
| **Hollow wrist** | A wrist in which media lines pass inside the wrist structure to the flange. |
| **Hollow forearm / through-arm** | The same idea applied to the forearm and upper arm. |
| **Dress pack** | The set of cables and hoses that follow the robot to the tool. |
| **Rotary union (swivel)** | A rotating joint that passes fluid (air, vacuum, coolant) between a fixed and a rotating part. |
| **Slip ring** | A rotating electrical coupling that passes power or signals through unlimited rotation. |
| **Axis range** | The permitted rotation angle of a joint. Some axes rotate continuously, others are limited. |

### Wrist Kinematic Configurations

#### Spherical Wrist (Roll-Pitch-Roll)

The three wrist axes intersect at one point. A typical industrial arrangement uses a roll (forearm twist, J4), a pitch (bend, J5), and a final roll (flange rotation, J6).

Benefits:

- **Decoupled kinematics:** the wrist center position depends only on the first three joints, giving closed-form inverse kinematics.
- **Compact tool orientation:** rotations occur about a point close to the flange, which keeps the sweep volume small.
- **Established dress-pack practice:** hollow-bore variants of this wrist are common.

Limits:

- A **wrist singularity** occurs when the J5 bend is near zero (J4 and J6 axes become collinear). Orientation control then loses one degree of freedom and joint speeds can spike near that configuration.
- A tool whose TCP lies far from the wrist center sweeps large arcs when reoriented.

Illustration of the spherical wrist geometry:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Spherical Wrist Axes (svg_diagram)</text>
<rect x="40" y="130" width="170" height="40" fill="#cfcfcf" stroke="#444444" stroke-width="1.5" />
<text x="125" y="155" text-anchor="middle" font-size="11" fill="#111111">Forearm (J4 roll axis along its length)</text>
<circle cx="235" cy="150" r="26" fill="#e3e3e3" stroke="#444444" stroke-width="1.5" />
<circle cx="235" cy="150" r="9" fill="#ffffff" stroke="#111111" stroke-width="2" />
<circle cx="235" cy="150" r="3" fill="#111111" />
<line x1="235" y1="86" x2="235" y2="120" stroke="#2a4f9a" stroke-width="2" />
<text x="235" y="80" text-anchor="middle" font-size="11" fill="#2a4f9a">J5 bend axis (perpendicular to page)</text>
<rect x="261" y="136" width="70" height="28" fill="#b9d3ee" stroke="#444444" stroke-width="1.5" />
<text x="296" y="154" text-anchor="middle" font-size="10" fill="#111111">Wrist housing</text>
<rect x="331" y="142" width="32" height="16" fill="#f2c078" stroke="#444444" stroke-width="1.5" />
<line x1="363" y1="130" x2="363" y2="170" stroke="#111111" stroke-width="3" />
<text x="363" y="186" text-anchor="middle" font-size="10" fill="#111111">Flange</text>
<line x1="20" y1="150" x2="420" y2="150" stroke="#c02020" stroke-width="1.2" stroke-dasharray="8,3,2,3" />
<text x="425" y="154" font-size="11" fill="#c02020">J4 and J6 axes (collinear when J5 = 0°)</text>
<circle cx="235" cy="150" r="5" fill="#c02020" stroke="#ffffff" stroke-width="1.5" />
<line x1="235" y1="178" x2="235" y2="215" stroke="#c02020" stroke-width="1" />
<text x="235" y="230" text-anchor="middle" font-size="11" fill="#c02020">Wrist center: all three axes intersect</text>
<text x="320" y="270" text-anchor="middle" font-size="11" fill="#111111">At J5 = 0° the J4 and J6 axes coincide, which is the wrist singularity.</text>
<text x="320" y="286" text-anchor="middle" font-size="10" fill="#555555">Schematic only. Not a specific product.</text>
</svg>

#### Roll-Pitch-Yaw (Three-Bend) Variants

Some designs use bend-bend-roll or three perpendicular-offset joints rather than roll-pitch-roll. These can reduce singularity regions in the working volume, but they change which orientations are reachable and how cables twist. [Inference: the practical difference depends on the design, so check the manufacturer's range table and singularity guidance.]

#### Offset (Non-Spherical) Wrist

Many collaborative robots use three similar modular rotary joints arranged with offsets, so the axes do not intersect. This allows a modular, low-cost design but typically leads to:

- Numerical or multi-solution inverse kinematics (still solvable in real time).
- Less predictable singularity positions that depend on the exact link offsets.
- A wrist that is wider and heavier for the same payload, because each joint houses its own motor, gear, brake, and encoder.

#### Two-Axis and Single-Axis Wrists

| Platform | Typical wrist | Tooling implication |
| --- | --- | --- |
| **SCARA** | A single rotary axis on the end of the Z spline (the theta axis) | Orientation is limited to rotation about the vertical. Hollow spline shafts are common for vacuum and electrical lines. |
| **Delta / parallel** | Optional fourth rotary axis through a central telescopic shaft | Rotary axis is long and light. Hollow or splined shafts carry vacuum or air to the gripper. |
| **Cartesian / gantry** | None, or an added $C$ axis and sometimes a tilt axis | A rotary union or slip ring is typically added for the tool. |
| **Two-axis wrist on 5-axis arms** | Two orienting axes after a three-axis positioning arm | Reduced orientation freedom. Used on lighter-duty or specialized robots. |
| **Painting and coating robots** | Hollow three-axis wrist with large bore | Designed for paint lines, atomizers, and explosion-proof requirements. Confirm hazardous-area ratings with the manufacturer. |

### Kinematic Basics for Spherical Wrists

For a robot with a spherical wrist, the wrist center position $\vec{p}_w$ is obtained from the desired TCP pose by moving back along the tool axis:

$$\vec{p}_w=\vec{p}_{TCP}-d_{t}\,R\,\hat{z}$$

where $R$ is the desired tool orientation, $\hat{z}$ is the tool-axis unit vector, and $d_t$ is the distance from the wrist center to the TCP (the wrist offset plus the tool length). The first three joints solve for $\vec{p}_w$. The last three joints then match the orientation $R$. Multiple solutions exist, most commonly separated by "flip" or "no-flip" wrist states.

The same property explains why the TCP offset matters. A long tool increases $d_t$, which increases the arc swept for a given orientation change:

$$\delta_{tip}\approx\theta\,L$$

where $\theta$ is a wrist rotation in radians and $L$ is the distance from the rotation center to the TCP.

### Hollow Wrist Options

#### Types of Hollow Configurations

| Option | Description | Typical use |
| --- | --- | --- |
| **Fully hollow arm and wrist** | The whole kinematic chain from base to flange has an internal passage | Painting, sealing, dispensing, welding, clean environments |
| **Hollow forearm and wrist, external upper arm** | Dress pack enters at the upper arm or elbow and goes through the wrist | Arc welding, handling with many process lines |
| **Hollow wrist only (hollow J6 or J5 and J6)** | Only the last axes are hollow | Light handling and assembly |
| **Side-exit cable ports** | Media pass inside part of the arm and exit at the wrist side to a tool | Grippers, valve packs, cameras |
| **Fixed passage with hollow shaft, partial range** | Hollow through-bore that limits axis rotation to protect lines | Cobots and compact robots |
| **Non-hollow, external dress pack** | Cables run on the outside, often in a protective sleeve | Standard handling, tool-specific dress packs |
| **Hollow tool flange (through-flange)** | The flange has a central bore, so lines or a shaft can pass through | Welding wire feeders, laser fibers, spindles |

Availability, bore diameters, and port locations vary by manufacturer and robot model.

#### Typical Media Passing Through the Wrist

- Power and signal cables (tool power, I/O, fieldbus, safety signals).
- Compressed air for pneumatic grippers, valves, and blow-off.
- Vacuum hoses for suction cups and vacuum generators.
- Coolant or water (for spindles, welding torches, or process cooling).
- Welding wire, shielding gas, and welding power.
- Fiber optic or laser delivery lines.
- Sealant, adhesive, or paint (fluid lines, sometimes through a dedicated hollow-wrist system).
- Camera cables, Ethernet, and USB.

#### Advantages of a Hollow Wrist

| Advantage | Detail |
| --- | --- |
| **Protection from damage** | Cables and hoses are shielded from collisions, heat, spatter, and abrasion. |
| **More predictable dress pack motion** | Lines follow the robot instead of swinging, which shortens teaching and prevents snagging on fixtures. |
| **Smaller sweep volume** | The outer envelope of the robot plus the dress pack is smaller. This enables tighter cell layouts. |
| **Reduced cable fatigue** | Controlled bend radius and twist angle extend cable life when designed properly. |
| **Cleaner appearance and hygiene** | Fewer exposed lines help in food, pharmaceutical, and cleanroom settings. |
| **Process stability** | For welding, a stable feeder-to-torch path limits wire feeding variation. |
| **Simpler offline programming** | Avoiding line collisions in simulation is less of an issue. |

#### Disadvantages and Trade-Offs

| Trade-off | Detail |
| --- | --- |
| **Larger wrist diameter** | The bore requires a larger wrist housing, which can reduce reach into tight spaces. |
| **Added mass and inertia** | The wrist may be heavier than a solid design, which can reduce the payload for a given robot size. [Behavior varies by manufacturer.] |
| **Limited reducer choice** | Hollow-shaft reducers and bearings have specific designs, and may limit torque density. |
| **Fixed line routing** | Lines cannot be re-routed easily. Replacement requires partial disassembly. |
| **Limited rotation range or required twist allowance** | Lines inside the wrist twist as axes rotate. Designs may limit the J4 or J6 range, or use rotary couplings. |
| **Service difficulty** | Inspection and replacement are harder than with external dress packs. |
| **Higher cost** | Hollow-wrist robots and their specialized hoses are often more expensive. |
| **Fixed pass-through capacity** | The bore size and number of ports are set by the robot model. |

### Cable and Hose Management Inside and Around the Wrist

#### Twist, Bend, and Fatigue

When a wrist axis rotates, lines passing through it twist. Torsion-rated cables and hoses are designed for this. Two principles from cable design apply:

- **Minimum bend radius:** do not bend below the manufacturer's rating, which is typically specified as a multiple of the cable diameter.
- **Twist per unit length:** limit the twist angle per meter of cable length to the cable rating. Longer free length lowers the twist rate for the same axis rotation:

$$\tau=\frac{\Delta\varphi}{L_{free}}$$

where $\Delta\varphi$ is the axis rotation and $L_{free}$ is the free (unclamped) cable length. If a cable is rated for a maximum twist $\tau_{max}$ (for example, in degrees per meter), the required free length for a given axis rotation is:

$$L_{free}\ge\frac{\Delta\varphi}{\tau_{max}}$$

**Illustrative example** (assumed values, not a specific cable): a cable rated for ±30°/m twist, on an axis that rotates ±180°. The required free length is at least $180/30=6$ m, which is not practical inside a wrist. That is why limited-rotation wrists, counter-rotating loops, and rotary couplings are used for large axis ranges.

#### Rotary Couplings

| Coupling | What it carries | Notes |
| --- | --- | --- |
| **Slip ring** | Electrical power and signals | Allows continuous rotation. Look at current rating, signal quality, contact wear, and EMC. |
| **Rotary union (swivel)** | Compressed air, vacuum, water, coolant | Seal friction, leakage, pressure limit, and speed limit matter. Multi-passage unions add height and friction. |
| **Fiber optic rotary joint** | Light or data | High cost, alignment sensitive. |
| **Wireless transmission** | Signals or power | Used when mechanical joints are not possible. Needs verification for latency and reliability. |
| **Cable carrier loop** | Cables with a controlled loop | Limits rotation but is simple and robust. |

A rotary coupling adds mass and length at the flange. Include it in the payload and CoG budget.

#### Axis Range and Tool Rotation

Many industrial robots allow J6 rotation beyond ±360° (some allow multiple turns), but a hollow wrist with lines may limit it. For tools with cables, the usable range is limited by the line design rather than by the axis limit.

| Tool type | Typical rotation approach |
| --- | --- |
| **Gripper with pneumatic lines** | Limited rotation, with a service loop or a rotary union |
| **Vacuum cup tool** | Rotary union for vacuum, or limited rotation |
| **Welding torch (hollow wrist)** | Through-wrist lines with a defined twist allowance |
| **Spindle** | Fixed mount, often no wrist rotation during cutting |
| **Camera or sensor** | Slip ring or limited rotation |

### Mechanical Interface at the Flange

| Item | Notes |
| --- | --- |
| **Flange standard** | ISO 9409-1 defines flange dimensions (bolt circle, locating features) for manipulating industrial robots. Verify the designation of your robot's flange against the standard. |
| **Flange bore** | A hollow flange has a central bore whose diameter limits the line or shaft that can pass through. |
| **Locating features** | Dowel pins and a center spigot give repeatable tool mounting. |
| **Media ports** | Some robots offer ports on the wrist or forearm (air, electrical connectors) rather than a through-bore. |
| **Tool changer** | A robot-side changer adds mass and mechanical interface. Passthrough ports on the changer have their own count and rating. |
| **Seals and protection** | The IP rating of the wrist depends on the model and the fitted covers. Verify against the data sheet. |

### Load Implications for Tooling

The wrist carries the tool load, and the choice of configuration affects the ratings:

- **Wrist moment and inertia limits** apply per axis (J4, J5, J6 on a 6-axis robot). Hollow designs may have lower limits than solid equivalents of the same payload class. [Inference: depends on the design.]
- **Dress-pack mass at the flange** counts as part of the load if it hangs from the tool.
- **Hollow-wrist robots** may publish separate load data for the forearm and wrist, and for the rated media.
- **Offset wrists** extend the effective lever arm from the wrist axes to the tool CoG compared with a compact spherical wrist. Moment and inertia calculations should use the real axis positions.

Refer to the manufacturer's load diagram and per-axis moment and inertia tables for the specific model.

### Configuration Comparison

| Feature | Spherical wrist (typical industrial) | Offset wrist (typical cobot) | Hollow-wrist industrial | SCARA theta axis | Cartesian $C$ axis |
| --- | --- | --- | --- | --- | --- |
| **Axes intersect** | Yes | No | Usually yes | n/a | n/a |
| **Closed-form IK** | Yes, with a suitable arm | Often yes for common layouts, otherwise numerical | Yes | Yes | Yes |
| **Wrist singularity** | At J5 = 0° (and similar) | Depends on offsets | At J5 = 0° (and similar) | None | None |
| **Compactness** | Very compact | Wider | Larger bore means larger wrist | Compact | Depends on rotary stage |
| **Dress-pack protection** | External or optional hollow | External or internal depending on model | Internal | Hollow spline option | External with rotary union or slip ring |
| **Typical tool rotation range** | Often more than ±360° at J6 | Often continuous or large | Limited by lines | Limited by cabling | Limited unless slip ring and union are used |
| **Typical use** | Handling, welding, assembly | Light assembly, machine tending, inspection | Painting, sealing, welding, dispensing | Fast planar assembly | Palletizing, orientation of parts |

### Selecting a Wrist and Hollow Option

```mermaid
flowchart TD
    A["Define tool, media and process"] --> B{"Tool needs power, air, vacuum, fluid or wire to the flange?"}
    B -- No --> C["Standard solid wrist, minimal dress pack"]
    B -- Yes --> D{"Process exposes lines to heat, spatter, paint or collisions?"}
    D -- Yes --> E["Prefer hollow wrist with through-routing"]
    D -- No --> F{"Many lines or large rotation range at the tool?"}
    F -- Yes --> G["Hollow wrist or rotary couplings (slip ring, union)"]
    F -- No --> H["External dress pack with service loop"]
    E --> I{"Hollow bore large enough for all lines and bend radius?"}
    G --> I
    H --> J["Check twist range and snag points"]
    I -- No --> K["Select larger robot, side-exit ports, or reduce lines"]
    I -- Yes --> L["Check wrist moment, inertia and payload with dress pack"]
    J --> L
    K --> L
    C --> L
    L --> M["Verify singularity avoidance and tool rotation range in simulation"]
```

Selection factors:

- **Process:** welding, painting, sealing, and dispensing favor hollow wrists. Handling often uses external lines with a service loop.
- **Space:** tight cells favor hollow wrists, but a larger wrist housing may collide in confined areas.
- **Media count and size:** check the bore diameter and the number of passages against the real hose and cable bundle.
- **Rotation requirement:** if the tool must rotate many turns, plan a slip ring or rotary union.
- **Cleanliness and washdown:** hollow, smooth wrists are easier to protect and clean.
- **Safety and hazardous areas:** explosion-proof wrists for paint lines have dedicated certifications. Confirm with the manufacturer.

### Worked Example: Line Twist and Routing Check

#### Scenario

A gripper on a 6-axis robot needs two 6 mm pneumatic lines and one 4-core signal cable passing through a hollow wrist. J6 must rotate ±270° between pick and place orientations. The line data below are illustrative assumptions, not specific products.

| Item | Value |
| --- | --- |
| J6 rotation required | ±270° (total swing 540°) |
| Rated torsion of lines, combined bundle | ±180°/m (assumed) |
| Free length available between clamps | 0.5 m |
| Minimum bend radius of the pneumatic line | 40 mm (assumed) |
| Wrist bore (assumed) | 30 mm diameter |
| Bundle outer diameter (assumed) | 22 mm |

#### Calculations

Twist per meter over the available free length, for a ±270° swing from center:

$$\tau=\frac{270}{0.5}=540\ \text{°/m}$$

This is 3 times the assumed rating of 180°/m. The required free length to stay within the rating is:

$$L_{free}\ge\frac{270}{180}=1.5\ \text{m}$$

Bore check: the 22 mm bundle fits in a 30 mm bore with 8 mm of diametral clearance.

#### Python Check

```python
def twist_check(rotation_deg, free_length_m, rated_deg_per_m):
    tau = rotation_deg / free_length_m
    need = rotation_deg / rated_deg_per_m
    return tau, need, tau <= rated_deg_per_m

rotation = 270.0     # deg from the neutral position
free_len = 0.5       # m
rated = 180.0        # deg/m, assumed

tau, need, ok = twist_check(rotation, free_len, rated)
print(f"Twist rate           : {tau:.0f} deg/m (rating {rated:.0f} deg/m)")
print(f"Required free length : {need:.2f} m (available {free_len:.2f} m)")
print(f"Twist check          : {'PASS' if ok else 'FAIL'}")

bore, bundle = 30.0, 22.0   # mm
print(f"Bore clearance       : {bore - bundle:.1f} mm diametral "
      f"({'PASS' if bundle < bore else 'FAIL'})")
```

**Output**

Values are rounded. Exact formatting depends on the Python version.



```
Twist rate           : 540 deg/m (rating 180 deg/m)
Required free length : 1.50 m (available 0.50 m)
Twist check          : FAIL
Bore clearance       : 8.0 mm diametral (PASS)
```

#### Interpretation

- The bundle **fits** in the bore, but the **twist rate is three times the rating**, so lines would fail early at the intended rotation.
- Options: limit J6 to about ±90° (twist of 180°/m over 0.5 m), lengthen the free span, split the rotation between J4 and J6, or use a slip ring and rotary union at the flange.
- Choosing a rotary union and slip ring adds mass and length to the tool. Recompute the payload, CoG, and wrist moment and inertia after adding them.
- Many robot controllers allow axis range limits and winding-state programming, so the program can avoid unwinding by the wrong direction. Confirm in the controller documentation.

### Commissioning and Maintenance of Hollow Wrist Systems

| Step | Purpose |
| --- | --- |
| **Verify bore and port availability** | Confirm that lines, connectors, and fittings fit before ordering tooling. |
| **Route with the correct bend radius and twist allowance** | Prevent premature failure. Follow the manufacturer's dress-pack guide. |
| **Fix lines at defined clamp points** | Keep the free-length span as designed. |
| **Check axis range limits** | Set software and mechanical limits that match the dress-pack allowance. |
| **Update payload data** | Include the lines, connectors, unions, and slip rings in the controller's payload mass and CoG. |
| **Inspect periodically** | Look for abrasion, kinks, loose clamps, and seal leakage at defined intervals. |
| **Use predictive replacement** | Replace dress packs on a time or cycle basis, since failures can stop production. |
| **Document** | Record line types, lengths, and replacement part numbers. |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assuming the bore fits the real hose and connector sizes | Tool cannot be dressed through the wrist, or connectors do not pass. |
| Ignoring twist rating when allowing large J6 rotation | Cable and hose failures, intermittent signals, air leaks. |
| Forgetting to add dress-pack mass to the payload | Underestimated payload and wrist moment. |
| Choosing a hollow wrist without checking the payload derating | Lower usable payload than expected. |
| Placing a rotary union with high friction at the flange | Increased drive torque and positional error at the tool. |
| Not considering wrist singularities in path planning | Speed spikes, path deviations, or program faults. |
| Treating cobot offset wrists as spherical in offline simulation | Wrong reachability and inverse kinematics results. |
| Mounting a tool without confirming the flange standard and locating features | Mounting mismatch, misalignment, or lack of repeatability. |
| Neglecting maintenance access to internal lines | Long downtime when a line fails. |
| Using non-torsion-rated cables in a rotating wrist | Rapid fatigue failure. |

### Best-Practice Checklist

- Choose the wrist configuration from the **orientation range, singularity behavior, and process** needed, not from payload alone.
- Confirm the **bore diameter, port count, and connector types** against the actual media and lines.
- Apply **torsion-rated cables and hoses** with defined free length and clamp points.
- Plan **rotary couplings** when the tool needs more rotation than the lines allow.
- Include **all dress-pack and coupling mass** in the payload, CoG, and inertia calculations.
- Check **wrist moment and inertia limits** per axis with the real tool.
- Verify **singularity avoidance** and reach in simulation, using the correct wrist model.
- Set **axis limits and winding handling** to protect the lines.
- Document **routing, clamps, and replacement intervals**, and keep spare dress packs.
- Check the **IP rating and any hazardous-area certification** where the environment requires it.

**Conclusion**

The wrist configuration sets how a robot orients its tool, and a hollow wrist determines how media reach that tool. Spherical wrists give clean kinematics and compact orientation motion, offset wrists suit modular collaborative designs, and single-axis rotary wrists serve SCARA, delta, and Cartesian platforms. Hollow options protect and organize dress packs but trade away some compactness, mass, and serviceability, and they work only within the bore, port, and twist limits that the manufacturer defines. A sound tooling design matches the wrist type to the process, verifies the bore and twist allowance for every line, adds the dress-pack and coupling mass to the payload budget, and checks singularities and rotation range before commissioning.

**Related Topics**

- Wrist moment and inertia limits
- Tool Center Point (TCP) definition and calibration
- Rotary unions, slip rings, and tool changer pass-through modules
- Dress-pack design and cable carrier selection for robots
- Singularities and inverse kinematics of spherical and offset wrists
- Collaborative robot joint modules and tool flange interfaces
- Painting and dispensing robot hollow-wrist systems
- Arc-welding torch mounting and through-wrist wire feeding
- ISO 9409-1 flange interfaces and adapter plate design
- Collision protection devices and breakaway couplings