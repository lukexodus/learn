## Tote, Bin, and Crate Handling


### Overview

Totes, bins, and crates are the dominant unit loads in intralogistics, e-commerce fulfillment, automotive line-side supply, food and beverage distribution, and agricultural handling. An end-effector for these containers must:

- Acquire containers reliably despite tolerance stack-up, damage, and contamination.
- Retain them during acceleration, tilt, and impact.
- Fit the reach envelope of racks, conveyors, and stacks.
- Release them with repeatable placement accuracy.

Unlike a cardboard case, a returnable plastic container has defined structural features (rims, handholds, ribs, bases) that can be used for form-closed gripping. This usually makes mechanical gripping more robust than vacuum.

### Container Families and Dimensional Standards

| Family | Typical Characteristics | Handling-Relevant Features |
| --- | --- | --- |
| Stackable/nestable plastic totes | Common modular footprints such as 600×400 mm and 400×300 mm, with heights varying by variant | Continuous top rim, side handholds, ribbed walls |
| Small load carriers (e.g., VDA 4500-style automotive containers) | Modular footprints derived from 600×400 mm, rigid walls, often with lids | Defined rim and base geometry; label panels |
| Euro-style containers | 600×400 mm footprint family aligned with the ISO modular system | Handholds, stacking lugs |
| Collapsible/folding containers | Hinged walls, reduced return volume | Wall flex, hinge zones that are poor grip points |
| Crates (beverage, produce, bakery) | Open lattice or slotted walls, often tapered | Slots/handles; low wall stiffness |
| Wire-mesh and metal bins | Steel mesh or sheet, high payload | Strong rims, magnetic or hook options |
| Corrugated or lidded bins | Low stiffness walls | Often unsuitable for side clamping |

Dimensional modularity is described in standards such as ISO 3394 (rectangular rigid transport packages). Exact dimensions, tolerances, and payload ratings vary by manufacturer and should be taken from the container datasheet.

### Handling Features and Interface Geometry

Key container features for end-effector design:

- **Top rim or lip:** the preferred load path. A continuous outward lip allows hook fingers to engage underneath for form closure.
- **Handholds:** discrete, strong grip points, but their position varies between container variants.
- **Side walls:** often tapered (draft angle for nesting) and ribbed. Friction clamping on tapered walls produces a vertical force component that can push the container out of the grip.
- **Base and feet:** a flat, stiff surface suitable for fork or scoop support.
- **Identification surfaces:** barcode or RFID labels on specific faces, which constrain where pads and fingers can contact.

Real containers show warping, creep, dents, and dimensional variation with temperature and age. Gripper designs therefore include lead-in chamfers, compliant mounts, and adjustable stroke.

### Gripping Strategies

#### Rim-Hook and Lip-Clamp Grippers

Two or more fingers approach from outside the container, move down past the wall, and close inward so hooks engage under the rim lip.

- **Load path:** the container weight bears on the hooks (form closure), so little clamping force is needed.
- **Advantages:** low grip force, no wall crushing, high payload capacity relative to gripper mass.
- **Limitations:** requires clearance beside the container, and the rim must be continuous and rigid. Neighboring containers in dense stacks or racks restrict access.
- **Variants:** pneumatic parallel jaws, electric linear-slide jaws, and swing-arm or rotary hooks.

#### Handhold Insertion

Fingers are inserted into the container handholds and expanded or rotated to lock behind the handhold.

- Good for crates and totes with open handles.
- Handhold position and size vary between container models, so mixed-container operation needs adjustable or multi-position fingers.
- Wear and cracking of handholds near the end of container life are a failure concern.

#### Side-Wall Friction Clamping

Pads press against opposite outer walls and hold the container by friction.

- Suitable when no rim is accessible or for rigid-walled containers.
- Wall stiffness limits clamp force. Excess force can buckle or deform thin plastic walls. Behavior varies by wall thickness, material, and temperature.
- Tapered walls and contamination (oil, condensation) reduce the effective friction coefficient.
- Pad materials: polyurethane, nitrile rubber, or textured elastomers.

#### Vacuum Gripping

Vacuum cups can pick from a flat top surface (lids, closed containers) or from side walls.

- Top-surface vacuum works well for lidded, sealed totes.
- Side-wall vacuum depends on friction in shear, since the wall is vertical. Capacity is much lower than the same vacuum on a horizontal surface (see Mechanical and Force Analysis).
- Open-top totes and lattice crates are generally not suitable for vacuum.
- Combining side vacuum with supporting tines under the base is a common hybrid.

#### Fork, Scoop, and Bottom-Support Tools

Flat tines or a scoop slide under the base. The tines carry the load, with side guides or a pusher to prevent slipping.

- Handles heavy, irregular, or fragile-walled containers.
- Needs clearance beneath the container, which often means lifting from a conveyor with gaps or from the top of a stack.
- Often used with a retaining clamp or pusher to contain the container against acceleration.

#### Multi-Container and Layer Grippers

- **Double-tote grippers** pick two containers at once, raising throughput per cycle.
- **Layer grippers** (clamshell, apron, or clamp types) pick a full layer of crates from a pallet, common in beverage palletizing.
- Containers on a layer must be positioned within the gripper's alignment tolerance.

#### Telescopic Load-Handling Devices

In automated storage and retrieval systems, load-handling devices on shuttles use telescopic forks or rim-engaging fingers to move totes between rack and shuttle. This is a related mechanism class, and the principles above (rim engagement, base support) still apply.

### Selection Matrix

| Method | Payload Capability | Rack Access | Container Variability Tolerance | Complexity |
| --- | --- | --- | --- | --- |
| Rim-hook | High | Needs side clearance | Medium (rim must exist) | Medium |
| Handhold insertion | High | Good | Low (position-specific) | Medium |
| Side-wall clamp | Medium | Needs side clearance | High | Low |
| Top-surface vacuum | Low to medium | Good (top access) | Low (needs lid/flat top) | Low |
| Side-wall vacuum | Low | Good | Medium | Low |
| Fork/scoop | High | Needs base access | High | Medium to high |

### Mechanical and Force Analysis

**Friction clamp.** For $n$ friction pads, friction coefficient $\mu$, container plus payload mass $m$, peak acceleration $a$, and safety factor $S$, the required normal force per pad is:

$$N = \frac{S\,m\,(g + a)}{n\,\mu}$$

**Rim hook (form closure).** The load is carried by hook bearing rather than friction. For $n_h$ hooks:

$$F_{hook} = \frac{S\,m\,(g + a)}{n_h}$$

This is typically much smaller than the friction clamp force for the same load, which is why rim-hooks are the default for heavy totes.

**Side-wall vacuum (shear-limited).** For $n$ cups of area $A$ at vacuum differential $\Delta P$:

$$F_{shear} = n\,\mu\,\Delta P\,A$$

For example, 4 cups of 50 mm diameter at 60 kPa with $\mu = 0.5$ give $A \approx 1.96\times10^{-3}\,\text{m}^2$, a normal force of about 118 N per cup, and about 236 N total shear capacity. With $S = 2$ and $a = 5\,\text{m/s}^2$, that supports roughly 8 kg of total mass. Actual capacity varies with surface condition, seal quality, and leakage.

**Center-of-gravity offset.** If the container's center of gravity is offset by $e$ from the grip axis, the gripper must resist a moment:

$$M = m\,g\,e$$

Loose contents shift during motion and can move the center of gravity, so offset should be treated as a worst-case range.

**Content retention.** Open-top totes limit the usable acceleration and tilt. The robot's motion profile (jerk and acceleration limits) is often constrained by the contents, not by the gripper. Limits depend on the product type and fill level.

### Sensing and Verification

- **Container presence and position:** photoelectric sensors, laser line scanners, or 2D/3D vision to localize the container before approach.
- **Rim/handle detection:** 3D vision or depth cameras for stacks with variable offset.
- **Grip confirmation:** jaw position feedback, proximity sensors at the hook, or motor current for electric grippers.
- **Weight and load verification:** a wrist force-torque sensor or load cell to check mass against the expected value and detect double picks or overloads.
- **Vacuum monitoring:** pressure or flow switches to detect leakage or loss.
- **Identification:** barcode or RFID readers positioned at a defined end-effector orientation or fixed station.

### Handling Variability

- **Compliance:** floating or spring-loaded mounts at the tool plate absorb positional error during hook engagement.
- **Lead-in geometry:** chamfered finger tips and angled hook surfaces guide fingers past the rim.
- **Adjustable jaw stroke:** servo-driven or multi-position jaws accommodate multiple footprints.
- **Mixed-container operation:** the controller selects a recipe (stroke, force, approach height) per container type, usually identified by vision or barcode.
- **Damaged containers:** cracked rims and warped walls should be detected through grip-position checks, with rejection to a manual-handling lane.

### Stacking, Destacking, and Depalletizing

- **Nestable containers** can stick together, particularly when vacuum builds between nested walls. Destacking tools often include finger lifters or separators.
- **Stackable containers** rely on stacking lugs. The gripper must release while keeping the container aligned over the lugs below.
- **Depalletizing stacks of totes** commonly uses a rim-hook gripper or layer gripper. Stack lean and pallet deformation require vision correction or a compliant tool.
- **Placement accuracy:** descent speed and compliant release help containers seat on lugs without bouncing.

### Safety, Hygiene, and Materials

- **Fail-safe retention:** grip should be maintained if power or air is lost, through spring-closed jaws, self-locking mechanisms, or pneumatic check valves. Vacuum systems may add reservoirs and check valves. Safety functions are commonly assessed per ISO 13849-1, and robot cell safety per ISO 10218.
- **Hygiene:** food and pharmaceutical settings use washdown-rated components (e.g., IP69K) and compliant materials, and avoid crevices.
- **ESD:** electronics totes may be conductive or dissipative, so gripper and pad materials may need ESD-safe selection.
- **Wear:** pads, hooks, and guide surfaces wear and should have inspection intervals.

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300" width="520" height="300" role="img">
<title>Rim-Hook Tote Gripper Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="520" height="300" fill="#ffffff" />
<text x="260" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">Rim-Hook Tote Gripper Cross-Section (svg_diagram)</text>
<rect x="130" y="50" width="260" height="30" fill="#cfd8dc" stroke="#37474f" />
<text x="260" y="70" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Palm / tool plate</text>
<rect x="108" y="80" width="10" height="44" fill="#90a4ae" stroke="#37474f" />
<rect x="108" y="116" width="30" height="8" fill="#90a4ae" stroke="#37474f" />
<rect x="402" y="80" width="10" height="44" fill="#90a4ae" stroke="#37474f" />
<rect x="382" y="116" width="30" height="8" fill="#90a4ae" stroke="#37474f" />
<polygon points="140,110 380,110 350,250 170,250" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<rect x="125" y="108" width="20" height="8" fill="#bbdefb" stroke="#1565c0" />
<rect x="375" y="108" width="20" height="8" fill="#bbdefb" stroke="#1565c0" />
<line x1="80" y1="100" x2="104" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="100" x2="416" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="150" x2="260" y2="225" stroke="#c62828" stroke-width="2" marker-end="url(#arr)" />
<text x="270" y="190" font-family="sans-serif" font-size="12" fill="#c62828">m·g + inertial load</text>
<text x="8" y="92" font-family="sans-serif" font-size="11" fill="#222">Finger closes</text>
<text x="432" y="92" font-family="sans-serif" font-size="11" fill="#222">Finger closes</text>
<text x="20" y="145" font-family="sans-serif" font-size="11" fill="#222">Hook under rim lip</text>
<text x="260" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">Tote (side section)</text>
</svg>

```mermaid
flowchart TD
    A["Container identified"] --> B{"Rigid rim or lip accessible?"}
    B -- Yes --> C{"Side clearance for fingers?"}
    C -- Yes --> D["Rim-hook or lip-clamp gripper"]
    C -- No --> E["Slim hook profile or fork gripper"]
    B -- No --> F{"Handholds available?"}
    F -- Yes --> G["Handhold insertion fingers"]
    F -- No --> H{"Sealed flat surface and light load?"}
    H -- Yes --> I["Vacuum with support tines"]
    H -- No --> J["Bottom fork or scoop with retaining clamp"]
```

### Example

The following illustrative Python snippet compares the required grip force for a friction clamp and a rim-hook design, then outlines a pick sequence. Controller APIs vary by vendor, so the sequence is pseudocode.

```python
G = 9.81

def friction_clamp_force(mass_kg, accel, mu, n_pads, safety_factor):
    return safety_factor * mass_kg * (G + accel) / (n_pads * mu)

def rim_hook_force(mass_kg, accel, n_hooks, safety_factor):
    return safety_factor * mass_kg * (G + accel) / n_hooks

mass, accel = 25.0, 5.0
print(f"Friction clamp: {friction_clamp_force(mass, accel, 0.4, 2, 2.0):.0f} N per pad")
print(f"Rim hook: {rim_hook_force(mass, accel, 2, 2.0):.0f} N per hook")

def pick_tote(robot, gripper, sensors, expected_mass_kg):
    robot.move_to(sensors.tote_pose_above())
    robot.descend_until(sensors.rim_clearance_reached)
    gripper.close_hooks()
    if not gripper.position_in_range():
        gripper.open()
        raise RuntimeError("No rim engaged")
    robot.lift_slowly(10)  # mm, test lift
    measured = sensors.wrist_mass_kg()
    if abs(measured - expected_mass_kg) > 0.15 * expected_mass_kg:
        robot.lower_and_release()
        raise RuntimeError("Mass mismatch: double pick or wrong tote")
    robot.move_with_profile(max_accel=5.0)
```

**Output**



```
Friction clamp: 926 N per pad
Rim hook: 370 N per hook
```

The rim-hook design carries the same load with well under half the force per contact, and the force is borne by the rim's form rather than by wall friction.

**Key Points**

- Rim-hook gripping gives form closure and is usually the most robust and lowest-force method for plastic totes.
- Friction clamping requires much higher normal force and is limited by wall stiffness and friction variation.
- Side-wall vacuum is shear-limited and typically supports far less mass than the same vacuum on a horizontal surface.
- Container variability (warping, damage, mixed families) should be handled with compliance, lead-in geometry, and adjustable strokes.
- Motion profiles are often limited by content retention in open-top containers rather than by grip capacity.
- Fail-safe retention, grip confirmation, and mass verification are standard parts of a safe design.

**Conclusion**

Effective tote, bin, and crate handling begins with the container's physical interface: its rim, handholds, wall stiffness, and base. The gripping method, whether rim-hook, handhold, clamp, vacuum, or fork, follows from which features are accessible and how much clearance the rack or stack allows. Force analysis, sensing, and variability handling turn that choice into a reliable system. Verify container-specific values against manufacturer datasheets, since dimensions, payload ratings, and friction behavior vary.

**Related Topics**

- Layer Grippers for Crate Palletizing
- Tote Destacking and Stacking Mechanisms
- Vacuum Cup Selection and Vacuum Generators
- Compliance Devices and Floating Mounts
- Force-Torque Sensing for Grip Verification
- Robotic Depalletizing Vision Systems
- Safety Functions for End-Effectors (Fail-Safe Retention)
- Tool Changers for Mixed-Container Operation