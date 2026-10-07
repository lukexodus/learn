## ISO 11593 and ISO 9409 Tooling Interface Standards


### Purpose and Scope

Robot end-effectors are mounted, exchanged, and described through a small set of mechanical interface standards. Two of them define the vocabulary of the problem:

| Standard | Title (short form) | What it standardizes |
| --- | --- | --- |
| **ISO 9409-1** | Manipulating industrial robots: Mechanical interfaces, Part 1: Plates | The circular **wrist flange** (plate) between robot and end-effector |
| **ISO 9409-2** | Manipulating industrial robots: Mechanical interfaces, Part 2: Shafts | The **shaft-type** mechanical interface for end-effectors |
| **ISO 11593** | Manipulating industrial robots: Automatic end effector exchange systems, Vocabulary and presentation of characteristics | The **terms** and **data-sheet format** used to describe automatic tool changers |

ISO 9409-1 defines the main dimensions, designation, and marking of a circular plate interface so that hand-mounted end-effectors stay exchangeable and keep their orientation, and it deliberately leaves other requirements of the coupling device undefined. It also contains no correlation of load-carrying ranges, so the appropriate interface size is selected by the user from the application and the robot's capacity. The interfaces also apply to simple handling systems outside the formal definition of manipulating industrial robots, such as pick-and-place units. [Reference number ISO 9409-1:2004(E) © ISO 2004 INTERNATIONAL STANDARD ISO +2](https://cdn.standards.iteh.ai/samples/36578/348a837664f444bc83e2902c7a5acf4c/ISO-9409-1-2004.pdf)

ISO 11593 defines terms for automatic end-effector exchange systems used with manipulating industrial robots, and per its published summary covers characteristics such as forces, moments (torques), and exchange times, with an annex giving a format for presenting a changer's characteristics. [iteh](https://standards.iteh.ai/catalog/standards/cen/41d99c61-6c62-4b69-90e6-1b72213aadd5/en-iso-11593-1997)

**Key Points**

- ISO 9409 answers "**does it bolt on and stay oriented?**" ISO 11593 answers "**how do we describe an automatic changer so products can be compared?**"
- Neither standard sets payload ratings, locking mechanisms, utility pass-through, or safety performance. Those come from the manufacturer's data sheet, the application risk assessment, and the safety standards.
- Both standards are old by standards-industry measure (ISO 9409-1 third edition is from 2004, and the ISO 11593 first edition is from 1996). Their current status and any later revision should be confirmed in the ISO catalog before citing them [Unverified].
- Many collaborative robots use proprietary quick-change interfaces, so conformity to ISO 9409-1 cannot be assumed from the robot's marketing category.

### Position in the Tooling Stack

A typical mechanical stack between the robot wrist and the workpiece looks like this:

(svg_diagram) Tooling interface stack and applicable standards

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Tooling interface stack and applicable standards</title>
<rect x="10" y="10" width="760" height="310" fill="#fafafa" stroke="#999" />
<text x="20" y="32" font-weight="bold">(svg_diagram) Mechanical stack from robot wrist to workpiece</text>
<rect x="30" y="50" width="200" height="40" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="75">Robot wrist (flange)</text>
<rect x="30" y="100" width="200" height="40" fill="#dcfce7" stroke="#15803d" />
<text x="42" y="125">Adapter plate (optional)</text>
<rect x="30" y="150" width="200" height="40" fill="#fef9c3" stroke="#a16207" />
<text x="42" y="175">Changer: master unit</text>
<rect x="30" y="200" width="200" height="40" fill="#fef9c3" stroke="#a16207" />
<text x="42" y="225">Changer: tool unit</text>
<rect x="30" y="250" width="200" height="40" fill="#ede9fe" stroke="#6d28d9" />
<text x="42" y="275">End-effector (gripper, tool)</text>
<line x1="230" y1="70" x2="330" y2="70" stroke="#000" stroke-width="2" />
<line x1="230" y1="120" x2="330" y2="120" stroke="#000" stroke-width="2" />
<line x1="230" y1="195" x2="330" y2="195" stroke="#000" stroke-width="2" />
<line x1="230" y1="270" x2="330" y2="270" stroke="#000" stroke-width="2" />
<rect x="330" y="50" width="420" height="40" fill="#fce7f3" stroke="#be185d" />
<text x="342" y="75">ISO 9409-1 plate (or ISO 9409-2 shaft) interface</text>
<rect x="330" y="100" width="420" height="40" fill="#fce7f3" stroke="#be185d" />
<text x="342" y="125">ISO 9409-1 on both faces, or proprietary pattern</text>
<rect x="330" y="150" width="420" height="90" fill="#e0f2fe" stroke="#0369a1" />
<text x="342" y="175">ISO 11593: vocabulary and data-sheet format</text>
<text x="342" y="195">Locking, repeatability, forces, moments, exchange time</text>
<text x="342" y="215">Utility modules: air, electrical, fieldbus, vacuum</text>
<rect x="330" y="250" width="420" height="40" fill="#fce7f3" stroke="#be185d" />
<text x="342" y="275">ISO 9409-1 or vendor pattern on tool side</text>
</svg>

The adapter plate is often needed because the robot flange pattern, the changer's mounting pattern, and the tool's pattern come from three different suppliers.

### ISO 9409-1: Plate Interface

#### What It Defines

| Element | Content |
| --- | --- |
| Geometry | Pitch circle diameter, number and size of mounting holes, centering feature, orientation (dowel) feature, overall plate dimensions |
| Designation | A short code identifying the interface, so a tool and a flange can be matched by name |
| Marking | How the interface designation is to be marked on the parts |
| Hollow center | The flange may have a hollow center, which allows cable or media pass-through |

The 1996 edition (form A) used a designation built from the pitch circle diameter, with an example of the form "ISO 9409-1-A 40". The 2004 edition changed the designation scheme. In current catalogs the typical format is `ISO 9409-1-<pitch circle diameter>-<number of holes>-<thread>`, for example `ISO 9409-1-50-4-M6`. Read the exact designation rule in the current text rather than relying on this summary.

#### Common Designations

The entries below are widely seen in vendor catalogs and are given for orientation only. **Verify dimensions, hole counts, thread sizes, and tolerances against the standard text** before drawing or machining anything [Unverified].

| Designation | Pitch circle diameter | Holes | Thread |
| --- | --- | --- | --- |
| ISO 9409-1-31.5-4-M5 | 31.5 mm | 4 | M5 |
| ISO 9409-1-40-4-M6 | 40 mm | 4 | M6 |
| ISO 9409-1-50-4-M6 | 50 mm | 4 | M6 |
| ISO 9409-1-63-4-M6 | 63 mm | 4 | M6 |
| ISO 9409-1-80-6-M6 | 80 mm | 6 | M6 |
| ISO 9409-1-100-6-M8 | 100 mm | 6 | M8 |

Larger flanges follow the same naming logic with larger diameters, more holes, and larger threads.

#### Size Selection

Because the standard has no load-range correlation, selection is an engineering decision:

1. Take the robot's **wrist flange designation** from its datasheet (and note whether it has a proprietary layer on top).
2. Compare the **tool or changer mounting pattern** with that designation. If they match, the tool bolts on directly. If not, add an **adapter plate**.
3. Check the **payload, moment, and torque ratings** of the robot, the adapter, the changer, and the tool as a series chain, because the weakest element governs.
4. Check the **overhang**: increasing tool length multiplies the moment at the flange.
5. Check **clearance and access** for fasteners, dowel pins, utility connectors, and dress pack.

#### Orientation and Alignment

A circular bolt pattern alone allows rotation by multiples of the bolt spacing. A dowel pin (or equivalent locating feature) fixes the **angular orientation**, which matters for:

- Repeatable tool frame relative to the flange after reassembly.
- Connector alignment on tool changers and utility modules.
- Vision and calibration data that assume a fixed rotation about the flange axis.

#### Coordinate Frame

The mechanical interface defines a coordinate system at the robot wrist that is the origin for **tool center point (TCP)** definition. The TCP is the reference point of the tool, expressed as an offset and orientation relative to the mechanical-interface frame. After any change of tool, the TCP must be re-entered or recalibrated, since the offset between the flange and the working point has changed.

### ISO 9409-2: Shaft Interface

ISO 9409-2 is the companion document for end-effectors mounted on a **cylindrical shaft** rather than a flange. ISO 9409 consists of two parts, Part 1 on plates and Part 2 on shafts, under the general title on mechanical interfaces. The shaft form is less common in modern robot wrists than the plate form, and is found mostly on legacy or specialized equipment. If a shaft interface is required, take the shaft diameter, tolerances, and anti-rotation feature from the current text of Part 2. [iteh](https://cdn.standards.iteh.ai/samples/36578/348a837664f444bc83e2902c7a5acf4c/ISO-9409-1-2004.pdf)

### ISO 11593: Automatic End-Effector Exchange Systems

#### Why It Exists

Automatic tool changers from different manufacturers describe their capabilities in different ways. A common vocabulary and a common presentation format make data sheets comparable, so an integrator can check, for example, the maximum moment on the changer against the application load.

#### Typical Characteristics Presented for a Changer

The exact list is given in the standard's annex. The table below reflects what changer data sheets typically state and is partly [Inference] with respect to the precise annex content.

| Characteristic | Meaning |
| --- | --- |
| Rated payload | Maximum mass the changer is rated to carry |
| Permitted forces | Axial (tension and compression) and lateral loads |
| Permitted moments | Bending moments and torque about the flange axis |
| Repeatability | Positional repeatability after re-coupling |
| Exchange time | Time to uncouple, move, and couple a tool (changer portion and total) |
| Operating pressure range | Supply pressure for locking mechanism if pneumatic |
| Locking principle | Mechanism that holds the tool unit (for example ball-lock with piston) |
| Lock-state sensing | Sensors that report locked and unlocked state |
| Utility pass-through | Pneumatic ports, electrical contacts, signal and fieldbus modules, vacuum, coolant |
| Number of cycles | Rated service life in coupling cycles |
| Mass and dimensions | Master and tool unit mass, envelope |
| Mounting interface | Flange and tool interface designation (often an ISO 9409-1 designation) |
| Environmental rating | Ingress protection, temperature, contamination tolerance |

#### Common Locking Principles

| Principle | Behavior | Notes |
| --- | --- | --- |
| Pneumatic ball-lock | Piston drives balls into a groove on the tool unit | Spring or mechanical holding force is used so the tool stays locked when air is lost |
| Electric lock | Motor-driven lock mechanism | Allows locking without compressed air; lock holding on power loss depends on design |
| Manual changer | Operator-actuated lock | Used for infrequent tool changes |

Whether a changer retains its grip on loss of air or power is a design characteristic that must be stated in the data sheet and verified in the application.

#### Exchange-Time Budget

Tool-change time is part of the machine cycle:

$$T_{change} = t_{approach} + t_{unlock} + t_{release} + t_{pickup} + t_{lock} + t_{comm} + t_{retract}$$

where $t_{comm}$ is the time for the new tool's electrical and fieldbus connections to re-establish and report ready. In practice, $t_{comm}$ can dominate for devices that start slowly after power-up, which is why industrial Ethernet protocols offer fast start-up features for tool changing.

### Load Check at the Interface

A first-pass check of the interface fasteners treats the moment on the flange as an axial load distributed over the bolt circle. For $n$ equally spaced bolts on a pitch circle of radius $r$, the peak additional axial load per bolt from a bending moment $M$ is approximately:

$$F_{bolt} \approx \frac{2M}{n\,r}$$

The moment itself is the load force times its lever arm from the flange:

$$M = m \cdot g \cdot k_{dyn} \cdot L$$

where $m$ is the total tool plus payload mass, $k_{dyn}$ is a dynamic factor covering acceleration, and $L$ is the distance from the flange to the center of gravity. Torque about the flange axis is carried by friction under bolt preload and by the dowel pin(s). A rough friction capacity is:

$$T_{fric} \approx \mu \cdot F_{preload} \cdot n \cdot r$$

**Example**

```python
def flange_check(m_total, cog_offset, accel_factor, n_bolts, pcd, preload, mu):
    """First-pass flange load estimate. Not a substitute for a bolted-joint calculation."""
    g = 9.81
    force = m_total * g * accel_factor           # N
    moment = force * cog_offset                  # N*m
    r = pcd / 2.0                                # m
    bolt_axial_extra = 2.0 * moment / (n_bolts * r)   # N per bolt (peak)
    friction_torque_cap = mu * preload * n_bolts * r  # N*m
    return force, moment, bolt_axial_extra, friction_torque_cap

# Illustrative inputs: 63 mm pitch circle, 4 bolts
f, m, fb, tf = flange_check(m_total=6.0, cog_offset=0.12, accel_factor=3.0,
                            n_bolts=4, pcd=0.063, preload=8000.0, mu=0.15)
print(f"Force = {f:.1f} N, Moment = {m:.1f} N*m")
print(f"Peak extra bolt load = {fb:.0f} N ({100*fb/8000:.1f}% of assumed preload)")
print(f"Friction torque capacity = {tf:.1f} N*m")
```

**Output**



```
Force = 176.6 N, Moment = 21.2 N*m
Peak extra bolt load = 336 N (4.2% of assumed preload)
Friction torque capacity = 151.2 N*m
```

The inputs are illustrative. Real joint design uses the fastener class, tightening method, surface condition, and a bolted-joint calculation method such as VDI 2230, plus the rated loads published for the robot flange, adapter, and changer. Dynamic loading from fast motion, collisions, and emergency stops can exceed the simple factor used here.

### Relationship to Safety Requirements

The mechanical interface standards are not safety standards, but the interface is a safety-relevant boundary. The safety framework for industrial robots (ISO 10218-1 for the robot and ISO 10218-2 for the application, in which the integrator performs a risk assessment of the whole robot application including the end-effector) places requirements on how tools are held, released, and powered.

| Interface-related hazard | Typical treatment |
| --- | --- |
| Tool release from the changer | Positive mechanical locking, lock-state sensing, interlock between tool power and lock state |
| Loss of air or electrical power | Locking design that retains the tool on power loss, verified by test |
| Unintended unlock during motion | Lock command only permitted when the robot is stationary at the tool stand, enforced in the control logic |
| Wrong tool mounted | Tool identification (coding, RFID, or device identity) verified before enabling motion |
| Overload of the interface | Load limits derived from the data sheet and checked against the application, including the dynamic load case |
| Fasteners loosening | Proper tightening, thread-locking measures, periodic inspection |

Where lock-state sensing or tool-present signals form part of a safety function, they belong to the safety-related control system and need an appropriate performance level (for example under ISO 13849-1), not just a convenience signal.

### Proprietary Interfaces and Interoperability

- Some collaborative-robot makers use proprietary quick-change interfaces, with integrated electrical and sometimes pneumatic pass-through, either on top of or instead of the raw ISO flange. Confirm the robot model's actual wrist interface and any proprietary layer before specifying tooling. [roboticsengineeringlab](https://roboticsengineeringlab.com/articles/robot-end-effector-selection)
- In cells that use several end-effectors on one robot, a tool changer sits between the ISO 9409-1 flange and the tool, allowing automatic tool swaps during the cycle. [roboticsengineeringlab](https://roboticsengineeringlab.com/articles/robot-end-effector-selection)
- Even when two parts both claim ISO 9409-1 conformity, check tolerances, thread or through-hole configuration, dowel pin provision, and **hollow-center clearance** for pass-through cabling.
- Mixed-vendor stacks add stack height and overhang, which reduces usable payload through the moment arm. Include adapters in the mass and center-of-gravity calculation.

### Selection and Engineering Workflow

```mermaid
flowchart TD
    A["Identify robot wrist interface designation and ratings"] --> B{"Proprietary quick-change layer present?"}
    B -- "Yes" --> C["Use vendor interface or adapter to ISO 9409-1"]
    B -- "No" --> D["Use ISO 9409-1 flange pattern directly"]
    C --> E{"Automatic tool exchange needed?"}
    D --> E
    E -- "Yes" --> F["Select changer using ISO 11593-style data sheet characteristics"]
    E -- "No" --> G["Fixed mounting with dowel and fasteners"]
    F --> H["Check payload, forces, moments, repeatability, exchange time"]
    G --> H
    H --> I["Check utility pass-through: air, power, signals, fieldbus, vacuum"]
    I --> J["Verify lock-state sensing and power-loss behavior"]
    J --> K["Include stack mass and overhang in robot payload data and risk assessment"]
    K --> L["Commission: tighten, align, calibrate TCP, test exchange cycle"]
```

### Design Checklist

| Item | Check |
| --- | --- |
| Interface designation | Robot flange, adapter faces, changer faces, and tool all identified and matched |
| Hole pattern and threads | Match in count, pitch circle, thread size, and depth; through-hole versus tapped |
| Alignment | Dowel pin and bore or centering feature present and fitted |
| Fasteners | Class, length, tightening torque, and locking method documented |
| Load chain | Robot, adapter, changer, and tool ratings all cover forces, moments, and torque with margin |
| Mass and COG | Combined tool mass and center of gravity entered in robot payload configuration |
| Utility pass-through | Ports and contacts match the tool's needs; dress pack routing and strain relief done |
| Lock behavior | Behavior on power or air loss specified and tested; lock sensing wired to safe inputs where needed |
| Tool identification | A means to verify the mounted tool before enabling motion |
| Exchange time | Measured and included in the cycle time |
| Calibration | TCP and payload data updated for each tool |
| Maintenance | Inspection interval for locking surfaces, seals, contacts, and fasteners |

### Inspection and Maintenance

- **Cleanliness**: debris on mating faces and locking surfaces causes misalignment and unreliable locking. Many changers offer covers or blow-off provisions for tools in the rack.
- **Wear**: locking balls, bores, and contact pins wear with cycles, which degrades repeatability and holding force. Track coupling cycles against the rated number.
- **Seals and contacts**: replace pneumatic seals and electrical contact pins on a schedule, since failures here appear as intermittent air leakage or signal dropouts.
- **Fasteners**: check tightening torque after initial operation and periodically, especially after a collision.
- **Repeatability test**: re-measure positional repeatability after changer service by repeatedly coupling the tool to a fixture or measuring device.
- **After collision**: inspect the flange, adapter, changer, and tool for deformation and re-verify locking and calibration before resuming production.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assuming ISO 9409-1 sets load ratings | Overloaded flange or adapter |
| Assuming a cobot flange is ISO 9409-1 without checking | Tool does not fit, or needs an unplanned adapter |
| Ignoring the added mass and moment arm of adapter and changer | Payload exceeded, accuracy and dynamic performance degraded |
| Not entering the new TCP and payload after a tool change | Path error, wrong force estimation, and incorrect safety speed or force limits |
| Treating lock sensing as non-safety signal | Safety function depends on components without adequate performance level |
| Leaving out hollow-center clearance for cabling | Cable pinch or abrasion at the flange |
| Mixing vendors without checking tolerances and dowel provisions | Poor alignment, wear, loss of repeatability |
| Assuming a 1990s or 2000s standard text is the latest | Citing a superseded edition or missing a revision |

### Conclusion

ISO 9409-1 and its shaft counterpart ISO 9409-2 standardize how an end-effector physically mates with a robot wrist, while ISO 11593 standardizes how automatic tool changers are described. Neither sets ratings, locking mechanisms, utility details, or safety performance, so a compliant tooling design combines these standards with manufacturer data sheets, bolted-joint and load calculations, safe tool-state handling, and the application risk assessment. The practical discipline is to identify the actual wrist interface, match every face in the stack, verify the load chain with dynamic margin, update TCP and payload for each tool, and confirm the lock behavior under power loss.

### Related Topics

- ISO 8373 vocabulary for robots and robotic devices
- ISO 9787 coordinate systems and motion nomenclatures
- ISO 9283 and ISO 9946 performance criteria and presentation of robot characteristics
- ISO/TR 20218-1 end-effector safety guidance
- Robot tool changer selection, utility modules, and lock monitoring
- Bolted-joint design (VDI 2230) and dowel pin fits
- Payload identification and TCP calibration procedures
- Tool identification methods (RFID, device identity, mechanical coding)
- Fast start-up of tool-side devices after a tool change
- Functional safety of lock-state signals (ISO 13849-1)