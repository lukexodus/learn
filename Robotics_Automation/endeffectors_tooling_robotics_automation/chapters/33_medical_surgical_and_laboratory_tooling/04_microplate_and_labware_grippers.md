## Microplate and Labware Grippers

### Prerequisites

Each concept below is defined briefly. Without these, the later sections (force sizing, grip strategies, calibration) will not make sense.

| Prerequisite | Short refresher |
| --- | --- |
| **End-effector** | The tool at the end of a robot arm or gantry that interacts with the workpiece. A *gripper* is an end-effector that holds an object. |
| **Friction (force-closure) grip** | The object is held by squeezing it between fingers. Holding force comes from the normal force times the friction coefficient. Example: pinching a book between two fingers. |
| **Form-closure grip** | The object is held by geometry, for example fingers hooked under a ledge, so gravity alone cannot free it even with no squeeze. |
| **SBS / ANSI SLAS microplate standard** | A family of standards (ANSI/SLAS 1 to 4) fixing the footprint, height, bottom-flange, and well-position dimensions of microplates. It is why one gripper can handle plates from many vendors. |
| **Repeatability vs. accuracy** | Repeatability is how tightly repeated moves land at the same point. Accuracy is how close they land to the true target. Plate handling is mostly limited by repeatability and by nest design. |
| **Teach point** | A stored robot pose, such as "plate hotel slot 3" or "reader tray", taught or calibrated during setup. |

**Key Points**

- A microplate gripper is a gripper specialised for the SBS plate footprint and similar labware.
- The core design problems are: holding without crushing or tilting, placing within the tolerance needed for pipetting tips and readers, and keeping liquid from spilling during motion.

---

### 1. What Is Being Gripped: Labware Geometry

#### 1.1 SBS microplate footprint

The ANSI/SLAS footprint standard specifies a nominal outer footprint of **127.76 mm × 85.48 mm** with a tolerance of about ±0.5 mm and rounded corners. Well position standards place the centre of well A1 at fixed offsets from the plate corner.

| Format | Well pitch | A1 centre offset (from left, from top) | Typical use |
| --- | --- | --- | --- |
| 96-well | 9.0 mm | 14.38 mm, 11.24 mm | General assays, culture, PCR |
| 384-well | 4.5 mm | 12.13 mm, 8.99 mm | High-throughput screening |
| 1536-well | 2.25 mm | 11.005 mm, 7.865 mm | Ultra-high-throughput screening |

Plate height, bottom flange shape, and mass vary by vendor and plate type. The table gives approximate values and should be checked against the vendor drawing for each labware item.

| Labware | Approx. height | Approx. empty mass | Handling notes |
| --- | --- | --- | --- |
| Standard 96-well flat plate | ~14.4 mm | tens of grams | Side or flange grip; lids add height |
| Deep-well 96 plate (1 to 2 mL) | ~40 to 45 mm | roughly 100 g | Heavy when filled (~190 g of liquid at 2 mL × 96 wells); tall, so tilt-prone |
| Skirted PCR plate | ~16 mm | light | Thin plastic; easy to deform; skirt may be used as a ledge |
| Semi-skirted / non-skirted PCR plate | varies | light | Weak edges; often carried on a rigid adapter or carrier |
| 384 / 1536 plate | ~10 to 14 mm | light | Tight placement tolerance because of small well pitch |
| Tip rack | varies | light | Tips are a contamination risk. Grip the frame, never the tips |
| Reservoir | varies | varies | Liquid sloshes. Use slow accelerations |
| Microscope slide | ~75 × 25 mm, ~1 mm thick | very light | Thin edge grip or slide carrier |
| Tube rack (SBS format) | SBS footprint | varies | Tubes may drop out if inverted or knocked |

#### 1.2 Non-plate labware

- **Tubes:** microcentrifuge tubes (1.5/2 mL), 2D-barcoded storage tubes in SBS-format racks, 15 mL and 50 mL conical tubes (approximately 17 mm and 30 mm outer diameter), and cryovials.
- **Dishes and flasks:** Petri dishes and culture flasks, which are round or irregular and need different finger profiles.
- **Carriers and adapters:** SBS-footprint carriers that make odd-shaped labware look like a standard plate to the gripper.

**Key Points**

- The SBS footprint is what makes generic plate grippers possible. A common strategy for non-SBS labware is to put it in an SBS carrier and grip the carrier.
- The standard fixes the footprint and well position, not the plate's rigidity, mass, or flange geometry. The gripper must tolerate that variation.

---

### 2. Gripper Anatomy

#### 2.1 Subsystems

1. **Actuator:** pneumatic cylinder, electric servo motor, or stepper motor.
2. **Transmission:** rack-and-pinion, lead screw, linkage, or cam that converts actuator motion into synchronised finger motion.
3. **Fingers (jaws):** the contact tooling, usually custom per labware family.
4. **Compliance elements:** springs, elastomer pads, or floating mounts that absorb misalignment.
5. **Sensors:** finger position, motor current or force, plate presence, and sometimes barcode readers or cameras.
6. **Wrist or rotation axis:** often needed to switch between landscape and portrait plate orientation.

#### 2.2 Actuation comparison

| Actuation | Advantages | Drawbacks |
| --- | --- | --- |
| Pneumatic | Simple, fast, inexpensive, high force density | Force is hard to tune finely, needs an air supply, and the stroke is binary unless sensors are added |
| Electric (servo) | Programmable force and width, position feedback, plate-size verification | Costlier, with a more complex controller |
| Electric (stepper, open loop) | Inexpensive, adequate for fixed labware | Limited force sensing; stall detection is indirect |
| Vacuum (suction cups) | Lifts lids and flat sealed surfaces without side access | Needs a vacuum source, and a seal is required (see Section 3.4) |

#### 2.3 Mechanical layouts

- **Parallel two-finger:** the most common layout. Both fingers move symmetrically, which self-centres the plate along the grip axis.
- **Single-moving-jaw:** one jaw is fixed and the other closes, which simplifies the mechanism. The plate is not self-centred, so placement relies on a stop or the nest.
- **Ledge ("paddle") fingers:** fingers have a thin lip that slides under the plate edge or skirt for form closure plus a light pinch.
- **Rotating gripper:** a gripper on a rotating wrist, used on some liquid handler transport arms, that can pick plates in either orientation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 320" role="img" aria-labelledby="t d">
<title id="t">Top view of a two-finger short-edge pinch on an SBS microplate (svg_diagram)</title>
<desc id="d">Plate footprint 127.76 mm by 85.48 mm with a 96-well grid; fingers close along the 127.76 mm axis.</desc>
<text x="260" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#4a5a6a">Two-Finger Short-Edge Pinch, Top View (svg_diagram)</text>
<rect x="100" y="40" width="320" height="214" rx="8" ry="8" fill="#e8eef4" fill-opacity="0.6" stroke="#4a5a6a" stroke-width="2" />
<rect x="124.75" y="56.75" width="270" height="180" fill="url(#wells)" />
<rect x="72" y="100" width="28" height="94" fill="#8aa1b5" stroke="#2c3e50" stroke-width="2" />
<rect x="420" y="100" width="28" height="94" fill="#8aa1b5" stroke="#2c3e50" stroke-width="2" />
<line x1="40" y1="147" x2="70" y2="147" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arr)" />
<line x1="480" y1="147" x2="450" y2="147" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arr)" />
<text x="56" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">close</text>
<text x="464" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">close</text>
<line x1="100" y1="272" x2="420" y2="272" stroke="#4a5a6a" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="260" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#4a5a6a">127.76 mm (grip axis)</text>
<text x="510" y="150" text-anchor="end" font-family="sans-serif" font-size="11" fill="#4a5a6a">85.48 mm</text>
<text x="260" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4a5a6a">Fingers: grey-blue. Well grid: 12 × 8, 9 mm pitch.</text>
</svg>

---

### 3. Gripping Strategies

#### 3.1 Side pinch (friction grip)

The fingers squeeze two opposite sides of the plate.

- **Short-edge pinch:** the grip axis spans the 127.76 mm dimension, and the fingers contact the two short sides.
- **Long-edge pinch:** the grip axis spans the 85.48 mm dimension, and the fingers contact the two long sides.

Which one is used depends on the system layout. The choice usually follows from which sides are accessible in the plate nests, hotels, and stackers.

**Advantages:** simple, fast, works on many plate types.

**Risks:** depends on friction and on the wall stiffness of the plate. Over-squeezing can bow the plate and shift well positions.

#### 3.2 Under-flange or ledge grip (form closure)

Fingers have a lip that supports the plate underside or skirt. The plate cannot slip down even if the squeeze force is lost.

**Advantages:** safer for heavy plates such as filled deep-well plates, and tolerant of low friction.

**Risks:** the plate must have a usable skirt or flange. Non-skirted PCR plates may not. The lip must clear the nest or adjacent plates, so the pick geometry is more demanding.

#### 3.3 Hybrid grip

A light side pinch for centring plus a ledge for support. This is common for heavy or high-value plates.

#### 3.4 Lid handling

Lids are separate objects with their own failure modes: lid sticking from condensation or static, and lid lift-off on pick. Common approaches:

- **Vacuum lid lifter:** suction cups on the lid top surface, with a parking nest for the lid while the plate is accessed.
- **Side-gripped lid:** fingers on the lid edge, which needs a lid that is rigid enough and a clear edge.
- **Mechanical hold-down:** a bar or feature that presses the plate down while the lid is pulled up, so the plate does not lift with the lid.

Sealed plates (foil or heat seals) are usually handled by dedicated sealer and peeler modules. The gripper only moves the plate between modules.

#### 3.5 Tube and vial grippers

- **V-notch fingers** centre round tubes of varying diameter.
- **Collet or wrapping fingers** hold the tube body firmly.
- **Pass-through designs** let the same finger carry a tube to a decapper or barcode reader.
- Tubes in SBS racks are often picked from the rack by a gripper that reaches between neighbours. This requires narrow fingers and clearance data from the rack drawing.

#### 3.6 Slides and flat substrates

Thin edge-contact jaws, or a slide carrier gripped by its frame. Direct gripping of the glass surface risks contamination and scratching.

**Key Points**

- Prefer form closure (ledge) for heavy or valuable plates, and friction pinch for light, standard plates.
- Never grip by features not designed to carry load, such as thin skirt tips or tube caps, unless the labware vendor confirms it.

---

### 4. Mechanical Design and Force Sizing

#### 4.1 Friction grip condition

For a two-finger friction grip, the total vertical friction force must resist gravity plus any vertical acceleration:

$$2\mu F_n \ge SF \cdot m\,(g + a)$$

Rearranged for the required normal force per finger:

$$F_n \ge \frac{SF \cdot m\,(g + a)}{2\mu}$$

where:

- $F_n$ is the normal (squeeze) force per finger
- $\mu$ is the finger-to-labware friction coefficient
- $m$ is the labware mass including contents and lid
- $g = 9.81\ \text{m/s}^2$
- $a$ is the peak vertical acceleration of the robot
- $SF$ is a safety factor, commonly 1.5 to 2 or more

#### 4.2 Worked example

**Example**

Filled deep-well plate: about 100 g plate plus about 190 g of aqueous liquid, so $m \approx 0.30\ \text{kg}$ (rounded for convenience). Assumptions (design values, not measured properties):

- $a = 2\ \text{m/s}^2$
- $\mu = 0.4$
- $SF = 2$

$$m(g + a) = 0.30 \times (9.81 + 2) = 3.54\ \text{N}$$



$$F_n \ge \frac{2 \times 3.54}{2 \times 0.4} = 8.85\ \text{N per finger}$$

**Output**

A required squeeze of roughly 9 N per finger. Several practical checks follow:

1. The plate walls must tolerate that force without noticeable bowing. Verify against the labware vendor's guidance and with a test run.
2. If the available force is too high for the plate, switch to a ledge (form-closure) design. The friction requirement then drops to a light centring force.
3. If $\mu$ is lower than assumed, the required force rises in proportion, so test with the actual finger and plate material pair.

#### 4.3 Geometry and stroke

- **Required open width:** $W_{open} = W_{plate} + 2c$, where $c$ is the per-side clearance. Clearance must cover the plate tolerance (about ±0.5 mm on the footprint), the robot's approach error, and any adjacent-labware clearance.
- **Closing travel:** at least $2c$ plus the compression of any compliant pads.
- **Lead-in chamfers:** chamfered finger tips and nest edges let the plate guide itself in when the approach error is small.

#### 4.4 Placement error budget

If the contributing errors are independent, a root-sum-square estimate is a common first approximation:

$$\epsilon_{total} \approx \sqrt{\epsilon_{robot}^2 + \epsilon_{teach}^2 + \epsilon_{grip}^2 + \epsilon_{nest}^2}$$

This assumes independence, which real systems may not satisfy, so treat the result as an estimate rather than a guarantee. A useful design rule is that $\epsilon_{total}$ should be a small fraction of the smallest feature the downstream tool needs to hit. For a 1536-well plate with a 2.25 mm pitch, the allowable error is far tighter than for a 96-well plate with a 9 mm pitch.

#### 4.5 Spill and slosh control

- Limit acceleration and jerk when moving liquid-filled plates.
- Keep the plate level. A tilted grip, even by one or two degrees, can wick liquid out of high-volume wells.
- Use a lid or seal for transit when the process allows it.
- Smooth the motion profile: S-curve or trapezoidal velocity profiles with a reduced final approach speed.

**Key Points**

- Size force from the heaviest realistic case, which is a fully loaded deep-well plate with a lid, not the empty plate.
- A larger gripper force is not always better, because plate distortion and finger wear both rise with force.

---

### 5. Materials and Surfaces

| Material | Typical role | Notes |
| --- | --- | --- |
| Anodised aluminium | Finger body | Light, rigid, corrosion-resistant; the anodised layer is hard but can wear |
| Stainless steel (316) | Ledge lips, wear parts | Durable and cleanable; heavier |
| PEEK / POM (acetal) | Finger inserts, nests | Low particle shedding, chemically resistant, easy to machine |
| Silicone or polyurethane pads | Friction surfaces | Raises $\mu$ and absorbs misalignment; may swell, tear, or shed particles over time, so inspect and replace on a schedule |
| PTFE | Low-friction guides | Reduces stiction on lead-ins; not for gripping surfaces |
| ESD-safe plastics | Dry or static-sensitive environments | Helps with static that sticks lids and light plates |

Considerations driven by the lab environment:

- **Sterility and contamination:** surfaces should be smooth, crevice-free, and compatible with the lab's cleaning agents (for example ethanol or hydrogen peroxide vapour). Whether a given material tolerates a given decontamination method should be confirmed with the material supplier.
- **Particle shedding:** matters in cleanroom or cell-culture settings.
- **Chemical exposure:** spilled solvents or buffers can degrade pads and seals.

---

### 6. Sensing and Control

#### 6.1 Sensing options

| Sensor | What it tells you |
| --- | --- |
| Finger position encoder | Measured grip width; detects a missing plate or wrong labware |
| Motor current / force estimate | Grip force; stall detection |
| Plate-presence sensor (optical or capacitive) | Confirms a plate is in the jaws |
| Force/torque sensor at the wrist | Detects collisions and misaligned placement |
| Barcode reader | Identifies the plate for tracking |
| Vision camera | Verifies orientation, lid state, or well-plate type |

#### 6.2 Width check as a labware verifier

When the gripper closes with a force limit, the final finger spacing should match the labware's expected width within tolerance. A mismatch indicates a wrong labware type, a plate not fully seated, a plate rotated 90°, or no plate.

#### 6.3 Pick-and-place sequence

```mermaid
flowchart TD
    A[Move above source nest] --> B[Open gripper to W_open]
    B --> C[Descend to pick height]
    C --> D[Close with force limit]
    D --> E{Width within tolerance?}
    E -- No --> F[Open, retreat, raise error]
    E -- Yes --> G[Lift with controlled acceleration]
    G --> H[Transit to target]
    H --> I[Descend to place height]
    I --> J[Open gripper]
    J --> K[Retreat and verify plate present in nest]
    K --> L{Plate confirmed?}
    L -- No --> F
    L -- Yes --> M[Done]
```

#### 6.4 Illustrative controller logic

**Example**

The class below is an illustrative sketch against a hypothetical driver interface. The method names (`set_force_limit`, `move_to_width`, and so on) are placeholders, not a real vendor API.

```python
import time

class PlateGripper:
    """Illustrative force-limited grasp with width verification.

    `drv` is a hypothetical driver exposing:
      set_force_limit(newtons), move_to_width(mm), read_width() -> mm,
      is_stalled() -> bool, open_to(mm)
    """

    def __init__(self, drv, expected_width_mm=127.76, tol_mm=1.0,
                 open_clearance_mm=4.0, force_n=9.0):
        self.drv = drv
        self.expected = expected_width_mm      # short-edge pinch axis
        self.tol = tol_mm                      # footprint tol (~0.5) + sensor margin
        self.open_width = expected_width_mm + 2 * open_clearance_mm
        self.force_n = force_n

    def release(self):
        self.drv.open_to(self.open_width)

    def grasp(self, timeout_s=2.0):
        self.drv.set_force_limit(self.force_n)
        # Command a width below nominal; the force limit stops the jaws on contact.
        self.drv.move_to_width(self.expected - 6.0)

        t0 = time.monotonic()
        while not self.drv.is_stalled():
            if time.monotonic() - t0 > timeout_s:
                self.release()
                raise RuntimeError("Grasp timeout: no contact detected (missing plate?)")
            time.sleep(0.01)

        measured = self.drv.read_width()
        if abs(measured - self.expected) > self.tol:
            self.release()
            raise RuntimeError(
                f"Width {measured:.2f} mm outside {self.expected} ± {self.tol} mm "
                "(wrong labware, rotated plate, or not seated)"
            )
        return measured
```

**Output**

On a successful grasp, `grasp()` returns the measured width (for example `127.9`). On failure, it opens the jaws and raises an error so the scheduler can retry or stop the run.

#### 6.5 Example: gripper-equipped liquid handler API

Some benchtop liquid handlers expose labware moves in their protocol API. As one example, the Opentrons Flex protocol API provides `move_labware` with an optional gripper flag. API behaviour and available parameters depend on the software version, so check the current documentation.

```python
from opentrons import protocol_api

metadata = {"protocolName": "Gripper plate transfer"}
requirements = {"robotType": "Flex", "apiLevel": "2.19"}

def run(protocol: protocol_api.ProtocolContext):
    plate = protocol.load_labware("nest_96_wellplate_200ul_flat", "D1")

    # Move the plate to another deck slot using the gripper
    protocol.move_labware(
        labware=plate,
        new_location="C2",
        use_gripper=True,
    )

    # Move it back with small pick-up and drop offsets (mm)
    protocol.move_labware(
        labware=plate,
        new_location="D1",
        use_gripper=True,
        pick_up_offset={"x": 0, "y": 0, "z": 2},
        drop_offset={"x": 0, "y": 0, "z": 1},
    )
```

Other platforms follow the same pattern: the user declares labware definitions and target locations, and the system plans gripper pick and place moves. Open-source, vendor-neutral libraries such as PyLabRobot also expose plate-move calls for supported hardware, but support varies by instrument and version.

---

### 7. System Integration

#### 7.1 Where plate grippers are mounted

| Platform | Typical use |
| --- | --- |
| Integrated transport arm on a liquid handler | Moves plates between deck positions, shakers, heaters, and readers on the same instrument |
| Deck-level gripper on a benchtop liquid handler | Moves labware between deck slots and modules |
| SCARA, Cartesian, or 6-axis arm on a workcell | Moves plates among instruments such as incubators, readers, sealers, centrifuges, and stackers |
| Collaborative robot (cobot) with a custom gripper | Flexible, lower-throughput lines, or retrofits where people share the workspace |
| Rail-mounted (7th axis) robot | Serves a long line of instruments |

#### 7.2 Communication and control interfaces

Common options include digital I/O (open/close and sensor signals), serial links such as RS-485 (Modbus RTU is common on electric grippers), fieldbuses such as EtherCAT or CAN, Ethernet-based protocols, and vendor SDKs. Lab-level orchestration software often sits above these using a device driver layer, and standards such as SiLA 2 aim to normalise device communication. Support varies by vendor.

#### 7.3 Interfaces to other modules

A gripper only works if its targets are designed for it:

- **Plate nests:** need chamfered lead-ins and clearance for the fingers to enter and exit.
- **Plate hotels and stackers:** finger access slots between shelves.
- **Incubators, readers, and centrifuges:** doors, trays, and buckets with defined plate positions and teach points.
- **Barcode stations:** the gripper must present the label to a fixed reader.

#### 7.4 Cobot-specific considerations

- Collaborative operation limits contact forces and pressures. Standards such as ISO 10218 and ISO/TS 15066 address robot and collaborative safety. Check the current editions, since the documents have been revised.
- Finger edges should be rounded, and pinch points between fingers should be limited in force and speed.
- Risk assessment must cover the whole application, including the labware and any sharp items, and not only the robot.

---

### 8. Teaching, Calibration, and Verification

#### 8.1 Teach procedure outline

1. Mount a rigid reference plate or a calibration plate with known features.
2. Jog the gripper above each nest and lower it to the pick position.
3. Record X, Y, Z and rotation for each target. Use a consistent reference such as plate bottom or flange top.
4. Confirm that the gripped plate is level and seated.
5. Repeat the transfer cycle several times and measure variation.
6. Store per-labware offsets, because plate thickness and flange shape differ by labware type.

#### 8.2 Verification

- Run repeated pick-and-place cycles and measure placement shift with a dial indicator, camera, or a downstream tool such as a pipetting alignment check.
- For liquid-handling workflows, a dye-based well-position test confirms that tips land where intended after a plate move.
- Re-verify after maintenance, after changing finger pads, after a crash, and on a periodic schedule.

#### 8.3 Common calibration pitfalls

- Teaching with one plate type and running another with a different flange height.
- Thermal drift when moving between chilled and heated modules. The size of this effect depends on materials and temperature range, so characterise it for the specific system.
- Wear of finger pads changing the effective grip width.

---

### 9. Failure Modes and Troubleshooting

| Symptom | Likely causes | Mitigations |
| --- | --- | --- |
| Plate slips during transit | Low $\mu$, worn pads, force too low, wet or dirty surfaces | Replace pads, raise force within plate limits, switch to ledge fingers |
| Plate deformation or shifted wells | Excess force, thin-walled plate | Reduce force, use a carrier or rigid adapter, use form closure |
| Plate drops on release | Plate not seated, nest geometry mismatch, static cling | Verify Z heights, add lead-ins, use ESD-safe materials |
| Crash at nest | Wrong teach point, rotated plate, tolerance stack | Width check on grasp, force/torque limits, nest chamfers |
| Lid comes off or sticks | Static, condensation, lid-plate fit | Hold-down feature, vacuum lid lifter, ionisers |
| Spill during transit | Acceleration too high, tilt, over-filled wells | Reduce speed and jerk, level the gripper, lid or seal the plate |
| Wrong labware detected | Width mismatch (not seated, rotated, or different type) | Raise an error and stop, check the labware definition |
| Cross-contamination | Fingers touching tips or plate tops, spills on fingers | Re-route the grip to the frame only, clean fingers on a schedule |

---

### 10. Hygiene, Cleaning, and Validation

- Define which finger surfaces touch labware and clean them on a documented schedule.
- Choose pad and finger materials that tolerate the lab's disinfectants. Confirm compatibility with the material supplier.
- In regulated environments, document the gripper's role in the validated process: installation qualification, operational qualification, preventive maintenance, and change control for finger or pad replacement.
- Keep records of calibration and verification results, tied to the labware definitions used.

---

### 11. Selection Checklist

1. **Labware list:** formats, heights, masses (empty and filled), lids, and any non-SBS items.
2. **Orientation and access:** which sides can the fingers reach in every nest, hotel, and instrument?
3. **Grip method:** side pinch, ledge, hybrid, or vacuum for lids.
4. **Force and stroke:** from the sizing equation, with realistic acceleration and a safety factor.
5. **Tolerance needs:** compare the placement budget with the smallest well pitch in the workflow.
6. **Sensing:** width verification, presence detection, and force limits.
7. **Environment:** sterility, cleaning agents, cleanroom limits, and ESD.
8. **Safety:** collaborative or caged operation, and the applicable standards.
9. **Integration:** control interface, software drivers, and scheduler support.
10. **Maintenance:** pad replacement interval, calibration frequency, and spares.

**Conclusion**

Microplate and labware grippers combine standard-driven geometry (the SBS footprint) with practical engineering of force, friction, compliance, sensing, and cleanliness. The most reliable designs match the grip method to the heaviest labware, verify the grasp with width and force feedback, and treat nests, finger lead-ins, and teach points as part of the gripper system.

---

### Checkpoint Questions

1. Why is the filled deep-well plate, rather than the empty standard plate, the right case for sizing grip force?
2. Name one advantage and one risk of a pure side-pinch grip compared with a ledge grip.
3. A gripper closes on a plate and reports a width 3 mm smaller than expected. List two possible causes and the controller's correct response.
4. Why does a 1536-well workflow demand tighter placement accuracy than a 96-well workflow?

**Answers**

1. It has the largest mass and the greatest spill and tilt risk, so it sets the worst-case force and acceleration limits.
2. Advantage: simple and works on many plates. Risk: relies on friction and can deform thin plates. A ledge grip supports the load by geometry and needs a usable skirt or flange.
3. For example, a rotated plate or the wrong labware type. The controller should release, retreat, and raise an error instead of continuing.
4. The well pitch is 2.25 mm versus 9 mm, so the same positional error represents a much larger fraction of the well spacing.

---

**Next Steps**

- Build a force and tolerance sizing sheet for your own labware list.
- Prototype finger profiles and test them on real plates with a teach-and-repeat cycle.
- Add width checking and force limiting to your gripper controller.

**Related Topics**

- Vacuum lid lifters and plate de-lidding tools
- Tube and vial decapping end-effectors
- Pipetting heads and multichannel tooling
- Tool changers and quick-change interfaces for lab robots
- Collaborative robot safety (ISO 10218, ISO/TS 15066) in laboratory cells
- Plate hotels, stackers, and nest design
- Vision-based labware verification
- Lab automation scheduling and device-driver standards (SiLA 2)
- Liquid handler deck calibration
- Cleaning, decontamination, and validation of laboratory robot tooling